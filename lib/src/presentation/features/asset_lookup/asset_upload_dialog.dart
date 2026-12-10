import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/material.dart'
    show InputDecoration, OutlineInputBorder, TextField;

import '../../../domain/entities/asset_lookup_row.dart';
import '../../../domain/entities/asset_upload.dart';
import '../../../domain/entities/camera_recording.dart';
import '../../../domain/entities/equipment.dart';
import '../../../domain/entities/upload_data_type.dart';
import '../../../domain/entities/work_history_item.dart';
import '../../core/themes/app_theme.dart';
import '../../core/upload/app_upload_manager.dart';
import '../../core/widgets/waveform_material_scope.dart';

typedef AssetUploadQueueRunner =
    Future<AssetUploadBatchResult> Function({
      required String jobId,
      required String passId,
      required String equipmentId,
      required String commentId,
      required List<AssetUploadQueueEntry> entries,
      required void Function(AssetUploadQueueItem item) onItemUpdated,
      required String subject,
      required String situation,
    });

typedef AssetRetryPostprocessRunner =
    Future<AssetUploadQueueItem> Function({
      required String assetId,
      required AssetUploadQueueItem base,
      required void Function(AssetUploadQueueItem item) onItemUpdated,
    });

typedef AssetStartTusRunner =
    Future<TusUploadSession> Function({
      required String jobId,
      required String passId,
      required String equipmentId,
      required DateTime? timeOrigin,
      required CameraRecordingFile file,
      required String subject,
      required String situation,
      required String dataTypeId,
      required String commentId,
    });

const _stepLabels = {
  'properties': '파일 속성',
  'duration': '길이',
  'normalize': '표준화',
  'timeline': '타임라인 배치',
  'report': '글자 인식·성적서',
};

Future<AssetUploadBatchResult?> showAssetUploadDialog(
  BuildContext context, {
  required List<WorkHistoryItem> jobs,
  required List<Equipment> equipment,
  required String initialJobId,
  required String initialPassId,
  required bool lockJob,
  required Future<AssetUploadFormats> Function() loadFormats,
  required Future<AssetPickResult> Function() pickFiles,
  required AssetUploadQueueRunner uploadQueue,
  required AssetRetryPostprocessRunner retryPostprocess,
  AssetStartTusRunner? startTusUpload,
  Future<List<UploadDataType>> Function()? loadDataTypes,
  AppUploadManager? uploadManager,
  List<CameraRecordingFile> initialFiles = const [],
  DateTime? initialTimeOrigin,
  bool filesLocked = false,
  bool timelineSaveMode = false,
  bool showScreenCommentField = false,
  String initialCommentId = '',
}) {
  return showDialog<AssetUploadBatchResult>(
    context: context,
    builder: (_) => _AssetUploadDialog(
      jobs: jobs,
      equipment: equipment,
      initialJobId: initialJobId,
      initialPassId: initialPassId,
      lockJob: lockJob,
      loadFormats: loadFormats,
      pickFiles: pickFiles,
      uploadQueue: uploadQueue,
      retryPostprocess: retryPostprocess,
      startTusUpload: startTusUpload,
      loadDataTypes: loadDataTypes,
      uploadManager: uploadManager,
      initialFiles: initialFiles,
      initialTimeOrigin: initialTimeOrigin,
      filesLocked: filesLocked,
      timelineSaveMode: timelineSaveMode,
      showScreenCommentField: showScreenCommentField,
      initialCommentId: initialCommentId,
    ),
  );
}

enum _TimeOriginNeed { hasFileTime, required, notNeeded }

class _DraftRow {
  _DraftRow({
    required this.localId,
    required this.file,
    required this.timeOriginController,
  });

  final String localId;
  final CameraRecordingFile file;
  final TextEditingController timeOriginController;
  String dataTypeId = '';
  String equipmentId = '';
  String passId = '';
  _TimeOriginNeed timeNeed = _TimeOriginNeed.required;
  AssetUploadQueueItem? progress;

  void dispose() {
    timeOriginController.dispose();
  }
}

class _AssetUploadDialog extends StatefulWidget {
  const _AssetUploadDialog({
    required this.jobs,
    required this.equipment,
    required this.initialJobId,
    required this.initialPassId,
    required this.lockJob,
    required this.loadFormats,
    required this.pickFiles,
    required this.uploadQueue,
    required this.retryPostprocess,
    this.startTusUpload,
    this.loadDataTypes,
    this.uploadManager,
    this.initialFiles = const [],
    this.initialTimeOrigin,
    this.filesLocked = false,
    this.timelineSaveMode = false,
    this.showScreenCommentField = false,
    this.initialCommentId = '',
  });

  final List<WorkHistoryItem> jobs;
  final List<Equipment> equipment;
  final String initialJobId;
  final String initialPassId;
  final bool lockJob;
  final Future<AssetUploadFormats> Function() loadFormats;
  final Future<AssetPickResult> Function() pickFiles;
  final AssetUploadQueueRunner uploadQueue;
  final AssetRetryPostprocessRunner retryPostprocess;
  final AssetStartTusRunner? startTusUpload;
  final Future<List<UploadDataType>> Function()? loadDataTypes;
  final AppUploadManager? uploadManager;
  final List<CameraRecordingFile> initialFiles;
  final DateTime? initialTimeOrigin;
  final bool filesLocked;
  final bool timelineSaveMode;
  final bool showScreenCommentField;
  final String initialCommentId;

  @override
  State<_AssetUploadDialog> createState() => _AssetUploadDialogState();
}

class _AssetUploadDialogState extends State<_AssetUploadDialog> {
  final TextEditingController _commonTimeOriginController =
      TextEditingController();
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _situationController = TextEditingController();
  final TextEditingController _screenCommentController =
      TextEditingController();

  final List<_DraftRow> _rows = [];
  AssetUploadFormats? _formats;
  List<UploadDataType> _dataTypes = const [];
  List<JobPassOption> _passes = const [];
  String _jobId = '';
  String _passId = '';
  String _equipmentId = '';
  String _error = '';
  bool _isUploading = false;
  int _idSeq = 0;
  AssetUploadBatchResult? _batchResult;

  String get _commentId => widget.initialCommentId.trim();

  bool get _uploadsToComment => _commentId.isNotEmpty;

  bool get _usesManagerEnqueue =>
      !widget.timelineSaveMode &&
      widget.uploadManager != null &&
      widget.startTusUpload != null;

  @override
  void initState() {
    super.initState();
    _jobId = widget.initialJobId;
    _passId = widget.initialPassId == jobCommonPassToken
        ? ''
        : widget.initialPassId;
    _passes = _passesOf(_jobId);
    // 녹화 저장만 촬영 시각을 기본으로. 그 외는 패스/작업 시작을 파일마다 채운다.
    final seedTime = widget.timelineSaveMode ? widget.initialTimeOrigin : null;
    final timeText = seedTime == null ? '' : _timeText(seedTime);
    if (timeText.isNotEmpty) {
      _commonTimeOriginController.text = timeText;
    }
    for (final file in widget.initialFiles) {
      _rows.add(_newRow(file, timeText: timeText));
    }
    _loadFormats();
    _loadDataTypes();
  }

  List<JobPassOption> _passesOf(String jobId) {
    for (final job in widget.jobs) {
      if (job.jobId == jobId) return job.passes;
    }
    return const [];
  }

  @override
  void dispose() {
    _commonTimeOriginController.dispose();
    _subjectController.dispose();
    _situationController.dispose();
    _screenCommentController.dispose();
    for (final row in _rows) {
      row.dispose();
    }
    super.dispose();
  }

  AssetUploadBatchResult _resultWithComment(AssetUploadBatchResult batch) {
    if (!widget.showScreenCommentField) {
      return batch;
    }
    return batch.copyWith(
      screenCommentBody: _screenCommentController.text.trim(),
    );
  }

  Future<void> _loadFormats() async {
    try {
      final formats = await widget.loadFormats();
      if (mounted) {
        setState(() => _formats = formats);
      }
    } catch (error) {
      if (mounted) {
        setState(() => _error = error.toString());
      }
    }
  }

  Future<void> _loadDataTypes() async {
    final loader = widget.loadDataTypes;
    if (loader == null) {
      return;
    }
    try {
      final types = await loader();
      if (!mounted) {
        return;
      }
      setState(() {
        _dataTypes = [
          for (final type in types)
            if (!type.inactive) type,
        ];
        for (final row in _rows) {
          _applyDataTypeGuess(row);
        }
      });
    } catch (error) {
      if (mounted) {
        setState(() => _error = error.toString());
      }
    }
  }

  _DraftRow _newRow(CameraRecordingFile file, {String timeText = ''}) {
    _idSeq += 1;
    final row = _DraftRow(
      localId: '$_idSeq',
      file: file,
      timeOriginController: TextEditingController(text: timeText),
    );
    row.equipmentId = _equipmentId;
    row.passId = _passId;
    _applyDataTypeGuess(row);
    _applyDefaultTimeOrigin(row);
    return row;
  }

  void _applyDataTypeGuess(_DraftRow row) {
    if (_dataTypes.isEmpty) {
      return;
    }
    final name = row.file.fileName.toLowerCase();
    UploadDataType? matched;
    for (final type in _dataTypes) {
      final glob = type.matchFileName.trim().toLowerCase();
      if (glob.isEmpty) {
        continue;
      }
      if (_matchesGlob(name, glob)) {
        if (matched != null) {
          matched = null;
          break;
        }
        matched = type;
      }
    }
    row.dataTypeId = matched?.dataTypeId ?? '';
    row.timeNeed = _timeNeedOf(row);
  }

  bool _matchesGlob(String name, String glob) {
    final pattern = RegExp(
      '^${RegExp.escape(glob).replaceAll('\\*', '.*')}\$',
      caseSensitive: false,
    );
    return pattern.hasMatch(name);
  }

  UploadDataType? _dataTypeOf(String id) {
    for (final type in _dataTypes) {
      if (type.dataTypeId == id) {
        return type;
      }
    }
    return null;
  }

  _TimeOriginNeed _timeNeedOf(_DraftRow row) {
    final type = _dataTypeOf(row.dataTypeId);
    if (type?.isAnchorStart == true) {
      return _TimeOriginNeed.notNeeded;
    }
    final lower = row.file.fileName.toLowerCase();
    if (lower.endsWith('.csv') || lower.endsWith('.tsv')) {
      // 절대 시각 CSV는 서버가 받을 수 있음 — 화면은 선택으로 둔다.
      return _TimeOriginNeed.hasFileTime;
    }
    final format = _formatOf(row.file.fileName);
    if (format?.timeOriginRequired == false) {
      return _TimeOriginNeed.hasFileTime;
    }
    return _TimeOriginNeed.required;
  }

  void _applyDefaultTimeOrigin(_DraftRow row) {
    row.timeNeed = _timeNeedOf(row);
    if (row.timeNeed == _TimeOriginNeed.notNeeded) {
      row.timeOriginController.text = '';
      return;
    }
    if (row.timeOriginController.text.trim().isNotEmpty) {
      return;
    }
    final passStart = _passStartedAt(row.passId.isEmpty ? _passId : row.passId);
    final fallback = passStart ?? _selectedJobStartedAt;
    if (fallback != null) {
      row.timeOriginController.text = _timeText(fallback);
    }
  }

  DateTime? _passStartedAt(String passId) {
    for (final pass in _passes) {
      if (pass.passId == passId) {
        return pass.startedAt;
      }
    }
    return null;
  }

  AssetUploadFormat? _formatOf(String fileName) {
    return _formats?.formatOf(fileName);
  }

  String _fileHint(CameraRecordingFile file) {
    if (_formats == null) {
      return '종류는 서버가 내용으로 정합니다.';
    }
    final format = _formatOf(file.fileName);
    if (format == null) {
      return '표에 없는 형식 — 종류 없이 등록만 됩니다(실행 파일은 거절)';
    }
    return '짐작: ${format.label}';
  }

  Future<void> _didTapPickFiles() async {
    if (widget.filesLocked) {
      return;
    }
    try {
      final picked = await widget.pickFiles();
      if (!mounted) {
        return;
      }
      if (picked.files.isEmpty && picked.warnings.isEmpty) {
        return;
      }
      setState(() {
        for (final file in picked.files) {
          _rows.add(
            _newRow(
              file,
              timeText: _commonTimeOriginController.text,
            ),
          );
        }
        _error = picked.warnings.join('\n');
        _batchResult = null;
      });
    } catch (error) {
      if (mounted) {
        setState(() => _error = error.toString());
      }
    }
  }

  void _didRemoveRow(_DraftRow row) {
    if (_isUploading || widget.filesLocked) {
      return;
    }
    setState(() {
      _rows.remove(row);
      row.dispose();
    });
  }

  void _didSelectJob(String jobId) {
    setState(() {
      _jobId = jobId;
      _passId = '';
      _passes = _passesOf(jobId);
    });
  }

  DateTime? get _selectedPassStartedAt {
    for (final pass in _passes) {
      if (pass.passId == _passId) {
        return pass.startedAt;
      }
    }
    return null;
  }

  DateTime? get _selectedJobStartedAt {
    for (final job in widget.jobs) {
      if (job.jobId == _jobId) {
        return job.workedAt;
      }
    }
    return null;
  }

  void _fillCommonTimeOrigin(DateTime value) {
    final text = _timeText(value);
    _commonTimeOriginController.text = text;
    for (final row in _rows) {
      row.timeOriginController.text = text;
    }
    setState(() {});
  }

  void _applyCommonTimeOriginToRows() {
    final text = _commonTimeOriginController.text;
    for (final row in _rows) {
      row.timeOriginController.text = text;
    }
    setState(() {});
  }

  String _timeText(DateTime value) {
    String two(int part) => part.toString().padLeft(2, '0');
    return '${value.year}-${two(value.month)}-${two(value.day)} '
        '${two(value.hour)}:${two(value.minute)}:${two(value.second)}';
  }

  DateTime? _parseTime(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) {
      return null;
    }
    return DateTime.tryParse(trimmed);
  }

  String? _validateBeforeUpload() {
    if (_rows.isEmpty) {
      return '파일을 고르세요.';
    }
    final maxBytes = _formats?.maxBytes ?? 0;
    for (final row in _rows) {
      if (maxBytes > 0 && row.file.byteLength > maxBytes) {
        return '${row.file.fileName}: 파일이 너무 큽니다. 한도는 $maxBytes bytes입니다.';
      }
      final timeText = row.timeOriginController.text.trim();
      if (timeText.isNotEmpty && _parseTime(timeText) == null) {
        return '${row.file.fileName}: 시간 0의 시각 형식이 올바르지 않습니다. 예: 2026-09-16 13:38:53';
      }
      final need = _timeNeedOf(row);
      if (need == _TimeOriginNeed.required && timeText.isEmpty) {
        return '${row.file.fileName}: 시간 0의 시각이 필요합니다(없으면 400).';
      }
      if (row.dataTypeId.isEmpty && _dataTypes.isNotEmpty) {
        // 미지정 허용 — 눈에 띄게만 하고 막지 않는다.
      }
    }
    return null;
  }

  Future<void> _didTapRetryPostprocess(_DraftRow row) async {
    final progress = row.progress;
    final assetId = progress?.result?.assetId ?? '';
    if (progress == null ||
        progress.status != AssetUploadItemStatus.postprocessFailed ||
        assetId.isEmpty ||
        _isUploading) {
      return;
    }
    setState(() {
      _isUploading = true;
      _error = '';
    });
    try {
      await widget.retryPostprocess(
        assetId: assetId,
        base: progress,
        onItemUpdated: (item) {
          if (!mounted) {
            return;
          }
          setState(() {
            row.progress = item;
          });
        },
      );
    } catch (error) {
      if (mounted) {
        setState(() => _error = error.toString());
      }
    } finally {
      if (mounted) {
        setState(() => _isUploading = false);
      }
    }
  }

  Future<void> _didTapUpload() async {
    final validationError = _validateBeforeUpload();
    if (validationError != null) {
      setState(() => _error = validationError);
      return;
    }
    if (_usesManagerEnqueue) {
      await _didTapUploadViaManager();
      return;
    }
    setState(() {
      _isUploading = true;
      _error = '';
      _batchResult = null;
      for (final row in _rows) {
        row.progress = AssetUploadQueueItem(
          localId: row.localId,
          fileName: row.file.fileName,
          status: AssetUploadItemStatus.waiting,
        );
      }
    });
    try {
      final result = await widget.uploadQueue(
        jobId: _uploadsToComment ? '' : _jobId,
        passId: _uploadsToComment
            ? ''
            : (_passId == jobCommonPassToken ? '' : _passId),
        equipmentId: _equipmentId,
        commentId: _commentId,
        subject: _subjectController.text.trim(),
        situation: _situationController.text.trim(),
        entries: [
          for (final row in _rows)
            AssetUploadQueueEntry(
              localId: row.localId,
              file: row.file,
              timeOrigin: _parseTime(row.timeOriginController.text),
            ),
        ],
        onItemUpdated: (item) {
          if (!mounted) {
            return;
          }
          setState(() {
            for (final row in _rows) {
              if (row.localId == item.localId) {
                row.progress = item;
                break;
              }
            }
          });
        },
      );
      if (!mounted) {
        return;
      }
      setState(() {
        _isUploading = false;
        _batchResult = _resultWithComment(result);
      });
    } catch (error) {
      if (mounted) {
        setState(() {
          _isUploading = false;
          _error = error.toString();
        });
      }
    }
  }

  Future<void> _didTapUploadViaManager() async {
    final startTus = widget.startTusUpload!;
    final manager = widget.uploadManager!;
    setState(() {
      _isUploading = true;
      _error = '';
    });
    final subject = _subjectController.text.trim();
    final situation = _situationController.text.trim();
    try {
      for (final row in _rows) {
        final session = await startTus(
          jobId: _uploadsToComment ? '' : _jobId,
          passId: _uploadsToComment
              ? ''
              : (row.passId.isEmpty
                    ? (_passId == jobCommonPassToken ? '' : _passId)
                    : row.passId),
          equipmentId: row.equipmentId.isEmpty ? _equipmentId : row.equipmentId,
          timeOrigin: row.timeNeed == _TimeOriginNeed.notNeeded
              ? null
              : _parseTime(row.timeOriginController.text),
          file: row.file,
          subject: subject,
          situation: situation,
          dataTypeId: row.dataTypeId,
          commentId: _commentId,
        );
        manager.enqueueSession(session: session, file: row.file);
      }
      if (!mounted) {
        return;
      }
      Navigator.of(context).pop(
        _resultWithComment(
          AssetUploadBatchResult(
            items: [
              for (final row in _rows)
                AssetUploadQueueItem(
                  localId: row.localId,
                  fileName: row.file.fileName,
                  status: AssetUploadItemStatus.uploading,
                  message: '적재 파이프라인에서 진행·재시도합니다.',
                ),
            ],
          ),
        ),
      );
    } catch (error) {
      if (mounted) {
        setState(() {
          _isUploading = false;
          _error = error.toString();
        });
      }
    }
  }

  void _didTapClose() {
    final batch = _batchResult;
    if (batch != null && batch.hasSuccess) {
      Navigator.of(context).pop(_resultWithComment(batch));
      return;
    }
    Navigator.of(context).pop();
  }

  bool get _canCloseWithResult =>
      _batchResult != null && !_isUploading && _batchResult!.hasSuccess;

  @override
  Widget build(BuildContext context) {
    final title = widget.timelineSaveMode
        ? (_uploadsToComment ? '코멘트에 업로드' : '타임라인에 업로드')
        : '파일 업로드';
    final primaryLabel = widget.timelineSaveMode ? '저장' : '업로드';
    return ContentDialog(
      title: Text(title),
      constraints: const BoxConstraints(maxWidth: 720, maxHeight: 760),
      content: SizedBox(
        width: 680,
        height: 560,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildQueueHeader(),
                    const SizedBox(height: 8),
                    if (_rows.isEmpty)
                      Text(
                        _usesManagerEnqueue
                            ? '파일을 먼저 고르세요. [업로드]는 시작만 하고 창을 닫으며, '
                                '조각 전송·재시도는 적재 파이프라인에서 합니다.'
                            : '파일을 여러 개 고르면 대기열에 넣고 올립니다.',
                        style: const TextStyle(fontSize: 12),
                      )
                    else
                      for (final row in _rows) ...[
                        _buildRow(row),
                        const SizedBox(height: 8),
                      ],
                    if (_rows.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      _buildPlacementPreview(),
                    ],
                    const SizedBox(height: 12),
                    _buildCommonFields(),
                    if (_error.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(_error, style: TextStyle(color: Colors.red)),
                    ],
                    if (_batchResult != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        '성공 ${_batchResult!.succeeded.length} · '
                        '실패 ${_batchResult!.failureNotes.length}',
                        style: const TextStyle(fontSize: 12),
                      ),
                      for (final note in [
                        ..._batchResult!.warningNotes,
                        ..._batchResult!.failureNotes,
                      ])
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            note,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        Button(
          onPressed: _isUploading ? null : _didTapClose,
          child: Text(_canCloseWithResult ? '닫기' : '취소'),
        ),
        if (_canCloseWithResult)
          FilledButton(
            onPressed: () =>
                Navigator.of(context).pop(_resultWithComment(_batchResult!)),
            child: const Text('완료'),
          )
        else
          FilledButton(
            onPressed: _isUploading ? null : _didTapUpload,
            child: Text(_isUploading ? '올리는 중…' : primaryLabel),
          ),
      ],
    );
  }

  Widget _buildCommonFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InfoLabel(
          label: '주제',
          child: _MultilineTextInput(
            controller: _subjectController,
            hintText: '주제(파일 공통 기본값)',
            enabled: !_isUploading,
          ),
        ),
        const SizedBox(height: 12),
        InfoLabel(
          label: '상황',
          child: _MultilineTextInput(
            controller: _situationController,
            hintText: '상황(파일 공통 기본값)',
            enabled: !_isUploading,
          ),
        ),
        if (widget.showScreenCommentField && !_uploadsToComment) ...[
          const SizedBox(height: 12),
          InfoLabel(
            label: '화면 코멘트',
            child: _MultilineTextInput(
              controller: _screenCommentController,
              hintText: '화면 코멘트 글 (없어도 됩니다)',
              enabled: !_isUploading,
            ),
          ),
        ],
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: InfoLabel(
                label: '작업',
                child: ComboBox<String>(
                  isExpanded: true,
                  value: _jobId,
                  items: [
                    if (!widget.lockJob)
                      const ComboBoxItem(value: '', child: Text('작업 미지정')),
                    for (final job in widget.jobs)
                      ComboBoxItem(
                        value: job.jobId,
                        child: Text(
                          job.commonKey,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                  onChanged: _isUploading || widget.lockJob
                      ? null
                      : (value) {
                          if (value != null) {
                            _didSelectJob(value);
                          }
                        },
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: InfoLabel(
                label: '패스',
                child: ComboBox<String>(
                  isExpanded: true,
                  value: _passId,
                  items: [
                    const ComboBoxItem(value: '', child: Text('작업 공용')),
                    for (final pass in _passes)
                      ComboBoxItem(
                        value: pass.passId,
                        child: Text('${pass.passNo}패스'),
                      ),
                  ],
                  onChanged: _jobId.isEmpty || _isUploading
                      ? null
                      : (value) {
                          if (value != null) {
                            setState(() => _passId = value);
                          }
                        },
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: InfoLabel(
                label: '장비',
                child: ComboBox<String>(
                  isExpanded: true,
                  value: _equipmentId,
                  items: [
                    const ComboBoxItem(value: '', child: Text('모름')),
                    for (final item in widget.equipment)
                      ComboBoxItem(
                        value: item.equipmentId,
                        child: Text(
                          item.equipmentName.isEmpty
                              ? item.equipmentCode
                              : item.equipmentName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                  onChanged: _isUploading
                      ? null
                      : (value) {
                          if (value != null) {
                            setState(() => _equipmentId = value);
                          }
                        },
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: InfoLabel(
                label: '시간 0의 시각(공통)',
                child: WaveformMaterialScope(
                  child: TextField(
                    controller: _commonTimeOriginController,
                    enabled: !_isUploading,
                    style: const TextStyle(color: AppTheme.INK, fontSize: 13),
                    cursorColor: AppTheme.ACCENT_STEEL,
                    decoration: _inputDecoration('2026-09-16 13:38:53'),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        const Text(
          '파일마다 시간 0을 따로 둘 수 있습니다. 액션캠·깊이 영상은 촬영 시각이 없을 수 있어 넣는 것이 좋습니다.',
          style: TextStyle(fontSize: 12),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            Button(
              onPressed: _isUploading ? null : _applyCommonTimeOriginToRows,
              child: const Text('공통 시각을 모든 파일에'),
            ),
            if (_selectedPassStartedAt != null)
              Button(
                onPressed: _isUploading
                    ? null
                    : () => _fillCommonTimeOrigin(_selectedPassStartedAt!),
                child: Text('패스 시작 ${_timeText(_selectedPassStartedAt!)}'),
              ),
            if (_selectedJobStartedAt != null)
              Button(
                onPressed: _isUploading
                    ? null
                    : () => _fillCommonTimeOrigin(_selectedJobStartedAt!),
                child: Text('작업 시작 ${_timeText(_selectedJobStartedAt!)}'),
              ),
            Button(
              onPressed: _isUploading
                  ? null
                  : () => _fillCommonTimeOrigin(DateTime.now()),
              child: const Text('현재 시각'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQueueHeader() {
    return Row(
      children: [
        if (!widget.filesLocked)
          Button(
            onPressed: _isUploading ? null : _didTapPickFiles,
            child: const Text('파일 고르기'),
          ),
        if (!widget.filesLocked) const SizedBox(width: 8),
        Text(
          _rows.isEmpty ? '선택한 파일 없음' : '${_rows.length}개 파일',
          style: const TextStyle(fontSize: 12),
        ),
        if (_isUploading) ...[
          const SizedBox(width: 12),
          const SizedBox(width: 16, height: 16, child: ProgressRing()),
        ],
      ],
    );
  }

  Widget _buildPlacementPreview() {
    final jobStart = _selectedJobStartedAt;
    final passStart = _selectedPassStartedAt ?? jobStart;
    if (jobStart == null && passStart == null) {
      return const Text(
        '놓일 자리: 작업·패스 시작 시각이 없어 미리보기 없음',
        style: TextStyle(fontSize: 12, color: AppTheme.STATUS_OFF),
      );
    }
    final lines = <String>[];
    for (final row in _rows) {
      final origin = row.timeNeed == _TimeOriginNeed.notNeeded
          ? (passStart ?? jobStart)
          : (_parseTime(row.timeOriginController.text) ?? passStart ?? jobStart);
      if (origin == null) {
        lines.add('${row.file.fileName}: 시각 미정');
        continue;
      }
      lines.add('${row.file.fileName}: ${_timeText(origin)}부터');
    }
    return Text(
      '놓일 자리 미리보기\n${lines.join('\n')}',
      style: const TextStyle(fontSize: 12),
    );
  }

  Widget _buildRow(_DraftRow row) {
    final format = _formatOf(row.file.fileName);
    final progress = row.progress;
    final need = _timeNeedOf(row);
    final requiredMark = need == _TimeOriginNeed.required ? ' *' : '';
    final needLabel = switch (need) {
      _TimeOriginNeed.hasFileTime => '파일 안 시각 있음',
      _TimeOriginNeed.required => '넣어야 함',
      _TimeOriginNeed.notNeeded => '필요 없음',
    };
    final missingType = row.dataTypeId.isEmpty && _dataTypes.isNotEmpty;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(
          color: missingType ? AppTheme.STATUS_WARN : const Color(0xFF3E424A),
        ),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  row.file.fileName,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (!_isUploading && !widget.filesLocked)
                IconButton(
                  icon: const Icon(FluentIcons.chrome_close, size: 12),
                  onPressed: () => _didRemoveRow(row),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(_fileHint(row.file), style: const TextStyle(fontSize: 12)),
          if (format != null && format.steps.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              '후처리: ${[for (final step in format.steps) _stepLabels[step] ?? step].join(' → ')}',
              style: const TextStyle(fontSize: 12),
            ),
          ],
          if (_dataTypes.isNotEmpty) ...[
            const SizedBox(height: 8),
            InfoLabel(
              label: missingType ? '데이터 유형 (미지정)' : '데이터 유형',
              child: ComboBox<String>(
                isExpanded: true,
                value: row.dataTypeId,
                items: [
                  const ComboBoxItem(value: '', child: Text('미지정')),
                  for (final type in _dataTypes)
                    ComboBoxItem(
                      value: type.dataTypeId,
                      child: Text(type.dataTypeName),
                    ),
                ],
                onChanged: _isUploading
                    ? null
                    : (value) {
                        if (value == null) {
                          return;
                        }
                        setState(() {
                          row.dataTypeId = value;
                          _applyDefaultTimeOrigin(row);
                        });
                      },
              ),
            ),
          ],
          const SizedBox(height: 8),
          InfoLabel(
            label: '시간 0의 시각$requiredMark ($needLabel)',
            child: WaveformMaterialScope(
              child: TextField(
                controller: row.timeOriginController,
                enabled: !_isUploading && need != _TimeOriginNeed.notNeeded,
                style: const TextStyle(color: AppTheme.INK, fontSize: 13),
                cursorColor: AppTheme.ACCENT_STEEL,
                decoration: _inputDecoration(
                  need == _TimeOriginNeed.notNeeded
                      ? 'ANCHOR_START — 패스 시작에 배치'
                      : '기본값은 패스(또는 작업) 시작',
                ),
              ),
            ),
          ),
          if (progress != null) ...[
            const SizedBox(height: 8),
            Text(_statusLine(progress), style: const TextStyle(fontSize: 12)),
            for (final warning in progress.warnings)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  warning,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFFE8A838),
                  ),
                ),
              ),
            if (progress.message.isNotEmpty &&
                (progress.status == AssetUploadItemStatus.failed ||
                    progress.status == AssetUploadItemStatus.postprocessFailed))
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  progress.message,
                  style: TextStyle(fontSize: 12, color: Colors.red),
                ),
              ),
            if (progress.status == AssetUploadItemStatus.postprocessFailed &&
                (progress.result?.assetId ?? '').isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Button(
                  onPressed: _isUploading
                      ? null
                      : () => _didTapRetryPostprocess(row),
                  child: const Text('후처리 다시 걸기'),
                ),
              ),
          ],
        ],
      ),
    );
  }

  String _statusLine(AssetUploadQueueItem progress) {
    final label = progress.status.label;
    if (progress.status == AssetUploadItemStatus.postprocessQueued &&
        progress.message.isNotEmpty) {
      return progress.message;
    }
    if (progress.status == AssetUploadItemStatus.postprocessRunning &&
        progress.progressPercent > 0) {
      return '$label ${progress.progressPercent.round()}%';
    }
    if (progress.status == AssetUploadItemStatus.uploading) {
      if (progress.progressPercent > 0) {
        return '$label ${progress.progressPercent.round()}%';
      }
      return label;
    }
    final assetId = progress.result?.assetId ?? '';
    if (assetId.isNotEmpty) {
      return '$label · 파일 $assetId';
    }
    return label;
  }

  InputDecoration _inputDecoration(String hintText) {
    return InputDecoration(
      isDense: true,
      hintText: hintText,
      hintStyle: TextStyle(
        color: AppTheme.INK.withValues(alpha: 0.45),
        fontSize: 13,
      ),
      filled: true,
      fillColor: AppTheme.SURFACE,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: Color(0xFF3E424A)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: Color(0xFF3E424A)),
      ),
    );
  }
}

class _MultilineTextInput extends StatelessWidget {
  const _MultilineTextInput({
    required this.controller,
    required this.hintText,
    required this.enabled,
  });

  final TextEditingController controller;
  final String hintText;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return WaveformMaterialScope(
      child: TextField(
        controller: controller,
        enabled: enabled,
        minLines: 2,
        maxLines: 4,
        style: const TextStyle(color: AppTheme.INK, fontSize: 13),
        cursorColor: AppTheme.ACCENT_STEEL,
        decoration: InputDecoration(
          isDense: true,
          hintText: hintText,
          hintStyle: TextStyle(
            color: AppTheme.INK.withValues(alpha: 0.45),
            fontSize: 13,
          ),
          filled: true,
          fillColor: AppTheme.SURFACE,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 8,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: const BorderSide(color: Color(0xFF3E424A)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(4),
            borderSide: const BorderSide(color: Color(0xFF3E424A)),
          ),
        ),
      ),
    );
  }
}
