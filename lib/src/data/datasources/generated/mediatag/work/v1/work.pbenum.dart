// This is a generated file - do not edit.
//
// Generated from mediatag/work/v1/work.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// 작업자 종류. 명장/일반 구분은 비교·학습 데이터의 핵심이고, 로봇 용접도 작업자로 둔다.
class WorkerType extends $pb.ProtobufEnum {
  static const WorkerType WORKER_TYPE_UNSPECIFIED =
      WorkerType._(0, _omitEnumNames ? '' : 'WORKER_TYPE_UNSPECIFIED');
  static const WorkerType WORKER_TYPE_MASTER =
      WorkerType._(1, _omitEnumNames ? '' : 'WORKER_TYPE_MASTER');
  static const WorkerType WORKER_TYPE_GENERAL =
      WorkerType._(2, _omitEnumNames ? '' : 'WORKER_TYPE_GENERAL');
  static const WorkerType WORKER_TYPE_ROBOT =
      WorkerType._(3, _omitEnumNames ? '' : 'WORKER_TYPE_ROBOT');

  static const $core.List<WorkerType> values = <WorkerType>[
    WORKER_TYPE_UNSPECIFIED,
    WORKER_TYPE_MASTER,
    WORKER_TYPE_GENERAL,
    WORKER_TYPE_ROBOT,
  ];

  static final $core.List<WorkerType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static WorkerType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const WorkerType._(super.value, super.name);
}

/// 패스 종류. 층간온도 등 패스에서 잰 값은 이 칸이 아니라 수치 태그(라벨 측정 항목 > interpass_temp)로 둔다.
class PassType extends $pb.ProtobufEnum {
  static const PassType PASS_TYPE_UNSPECIFIED =
      PassType._(0, _omitEnumNames ? '' : 'PASS_TYPE_UNSPECIFIED');
  static const PassType PASS_TYPE_ROOT =
      PassType._(1, _omitEnumNames ? '' : 'PASS_TYPE_ROOT');
  static const PassType PASS_TYPE_HOT =
      PassType._(2, _omitEnumNames ? '' : 'PASS_TYPE_HOT');
  static const PassType PASS_TYPE_FILL =
      PassType._(3, _omitEnumNames ? '' : 'PASS_TYPE_FILL');
  static const PassType PASS_TYPE_CAP =
      PassType._(4, _omitEnumNames ? '' : 'PASS_TYPE_CAP');

  static const $core.List<PassType> values = <PassType>[
    PASS_TYPE_UNSPECIFIED,
    PASS_TYPE_ROOT,
    PASS_TYPE_HOT,
    PASS_TYPE_FILL,
    PASS_TYPE_CAP,
  ];

  static final $core.List<PassType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static PassType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PassType._(super.value, super.name);
}

class DataTypeJudge extends $pb.ProtobufEnum {
  static const DataTypeJudge DATA_TYPE_JUDGE_UNSPECIFIED =
      DataTypeJudge._(0, _omitEnumNames ? '' : 'DATA_TYPE_JUDGE_UNSPECIFIED');
  static const DataTypeJudge DATA_TYPE_JUDGE_TIME =
      DataTypeJudge._(1, _omitEnumNames ? '' : 'DATA_TYPE_JUDGE_TIME');
  static const DataTypeJudge DATA_TYPE_JUDGE_REPORT =
      DataTypeJudge._(2, _omitEnumNames ? '' : 'DATA_TYPE_JUDGE_REPORT');

  static const $core.List<DataTypeJudge> values = <DataTypeJudge>[
    DATA_TYPE_JUDGE_UNSPECIFIED,
    DATA_TYPE_JUDGE_TIME,
    DATA_TYPE_JUDGE_REPORT,
  ];

  static final $core.List<DataTypeJudge?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static DataTypeJudge? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DataTypeJudge._(super.value, super.name);
}

/// 자동 배치 기준 — 작업 · 패스에 붙인 파일의 Clip을 어디에 놓나.
class DataTypePlacement extends $pb.ProtobufEnum {
  static const DataTypePlacement DATA_TYPE_PLACEMENT_UNSPECIFIED =
      DataTypePlacement._(
          0, _omitEnumNames ? '' : 'DATA_TYPE_PLACEMENT_UNSPECIFIED');
  static const DataTypePlacement DATA_TYPE_PLACEMENT_RECORDED =
      DataTypePlacement._(
          1, _omitEnumNames ? '' : 'DATA_TYPE_PLACEMENT_RECORDED');

  /// 첨부한 패스 시작(패스 없이 붙였으면 작업 시작)에. recorded_at은 실제 촬영 시각 그대로 두고 Clip 위치만 —
  /// 촬영 시각과 보여 줄 위치가 다른 자료(각도로 정렬한 용접 전 · 후 비드 · PT 영상)용. 패스보다 길면 끝이 잘린다.
  static const DataTypePlacement DATA_TYPE_PLACEMENT_ANCHOR_START =
      DataTypePlacement._(
          2, _omitEnumNames ? '' : 'DATA_TYPE_PLACEMENT_ANCHOR_START');
  static const DataTypePlacement DATA_TYPE_PLACEMENT_NONE =
      DataTypePlacement._(3, _omitEnumNames ? '' : 'DATA_TYPE_PLACEMENT_NONE');

  static const $core.List<DataTypePlacement> values = <DataTypePlacement>[
    DATA_TYPE_PLACEMENT_UNSPECIFIED,
    DATA_TYPE_PLACEMENT_RECORDED,
    DATA_TYPE_PLACEMENT_ANCHOR_START,
    DATA_TYPE_PLACEMENT_NONE,
  ];

  static final $core.List<DataTypePlacement?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static DataTypePlacement? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const DataTypePlacement._(super.value, super.name);
}

class CollectionView extends $pb.ProtobufEnum {
  static const CollectionView COLLECTION_VIEW_UNSPECIFIED =
      CollectionView._(0, _omitEnumNames ? '' : 'COLLECTION_VIEW_UNSPECIFIED');

  /// 옛 값 — 장비 · 작업자부터 펼치던 보기는 2026-11-18에 없앴다. 옛 화면이 깨지지 않게 받아서 공사 보기로 답한다(노드 path의 view는
  /// 보낸 값 그대로). 새 코드는 PROJECT와 worker_id 필터를 쓴다. 화면이 옮기면 reserved로 바꾼다.
  @$core.Deprecated('This enum value is deprecated')
  static const CollectionView COLLECTION_VIEW_EQUIPMENT =
      CollectionView._(1, _omitEnumNames ? '' : 'COLLECTION_VIEW_EQUIPMENT');
  @$core.Deprecated('This enum value is deprecated')
  static const CollectionView COLLECTION_VIEW_WORKER =
      CollectionView._(2, _omitEnumNames ? '' : 'COLLECTION_VIEW_WORKER');
  static const CollectionView COLLECTION_VIEW_PROJECT =
      CollectionView._(3, _omitEnumNames ? '' : 'COLLECTION_VIEW_PROJECT');

  static const $core.List<CollectionView> values = <CollectionView>[
    COLLECTION_VIEW_UNSPECIFIED,
    COLLECTION_VIEW_EQUIPMENT,
    COLLECTION_VIEW_WORKER,
    COLLECTION_VIEW_PROJECT,
  ];

  static final $core.List<CollectionView?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static CollectionView? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CollectionView._(super.value, super.name);
}

/// 노드가 어느 단계인가. UNSPECIFIED = 루트(첫 단계 목록을 달라는 뜻).
class CollectionLevel extends $pb.ProtobufEnum {
  static const CollectionLevel COLLECTION_LEVEL_UNSPECIFIED = CollectionLevel._(
      0, _omitEnumNames ? '' : 'COLLECTION_LEVEL_UNSPECIFIED');
  static const CollectionLevel COLLECTION_LEVEL_PROJECT =
      CollectionLevel._(3, _omitEnumNames ? '' : 'COLLECTION_LEVEL_PROJECT');
  static const CollectionLevel COLLECTION_LEVEL_JOB =
      CollectionLevel._(4, _omitEnumNames ? '' : 'COLLECTION_LEVEL_JOB');
  static const CollectionLevel COLLECTION_LEVEL_ITEM =
      CollectionLevel._(6, _omitEnumNames ? '' : 'COLLECTION_LEVEL_ITEM');

  static const $core.List<CollectionLevel> values = <CollectionLevel>[
    COLLECTION_LEVEL_UNSPECIFIED,
    COLLECTION_LEVEL_PROJECT,
    COLLECTION_LEVEL_JOB,
    COLLECTION_LEVEL_ITEM,
  ];

  static final $core.Map<$core.int, CollectionLevel> _byValue =
      $pb.ProtobufEnum.initByValue(values);
  static CollectionLevel? valueOf($core.int value) => _byValue[value];

  const CollectionLevel._(super.value, super.name);
}

class SegmentUnit extends $pb.ProtobufEnum {
  static const SegmentUnit SEGMENT_UNIT_UNSPECIFIED =
      SegmentUnit._(0, _omitEnumNames ? '' : 'SEGMENT_UNIT_UNSPECIFIED');
  static const SegmentUnit SEGMENT_UNIT_JOB =
      SegmentUnit._(1, _omitEnumNames ? '' : 'SEGMENT_UNIT_JOB');
  static const SegmentUnit SEGMENT_UNIT_PASS =
      SegmentUnit._(2, _omitEnumNames ? '' : 'SEGMENT_UNIT_PASS');

  static const $core.List<SegmentUnit> values = <SegmentUnit>[
    SEGMENT_UNIT_UNSPECIFIED,
    SEGMENT_UNIT_JOB,
    SEGMENT_UNIT_PASS,
  ];

  static final $core.List<SegmentUnit?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static SegmentUnit? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SegmentUnit._(super.value, super.name);
}

class TimeBasis extends $pb.ProtobufEnum {
  static const TimeBasis TIME_BASIS_UNSPECIFIED =
      TimeBasis._(0, _omitEnumNames ? '' : 'TIME_BASIS_UNSPECIFIED');

  /// 작업 구간: 작업은 자기 시작~종료, 위 단계(공사·장비·작업자)는 그 아래 작업들의 처음 시작~마지막 종료,
  /// 파일은 속한 패스(없으면 작업)의 구간
  static const TimeBasis TIME_BASIS_WORK =
      TimeBasis._(1, _omitEnumNames ? '' : 'TIME_BASIS_WORK');

  /// 수집 구간: 그 아래 파일들의 처음 기록 시작(recorded_at)~마지막 기록 끝(recorded_at + duration_ns), 파일은 자기 구간
  static const TimeBasis TIME_BASIS_COLLECTION =
      TimeBasis._(2, _omitEnumNames ? '' : 'TIME_BASIS_COLLECTION');

  static const $core.List<TimeBasis> values = <TimeBasis>[
    TIME_BASIS_UNSPECIFIED,
    TIME_BASIS_WORK,
    TIME_BASIS_COLLECTION,
  ];

  static final $core.List<TimeBasis?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static TimeBasis? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TimeBasis._(super.value, super.name);
}

class TimeWarningCode extends $pb.ProtobufEnum {
  static const TimeWarningCode TIME_WARNING_CODE_UNSPECIFIED =
      TimeWarningCode._(
          0, _omitEnumNames ? '' : 'TIME_WARNING_CODE_UNSPECIFIED');
  static const TimeWarningCode TIME_WARNING_CODE_PASS_NOT_OVERLAPPED =
      TimeWarningCode._(
          1, _omitEnumNames ? '' : 'TIME_WARNING_CODE_PASS_NOT_OVERLAPPED');
  static const TimeWarningCode TIME_WARNING_CODE_RECORDED_OUTSIDE_JOB =
      TimeWarningCode._(
          2, _omitEnumNames ? '' : 'TIME_WARNING_CODE_RECORDED_OUTSIDE_JOB');

  static const $core.List<TimeWarningCode> values = <TimeWarningCode>[
    TIME_WARNING_CODE_UNSPECIFIED,
    TIME_WARNING_CODE_PASS_NOT_OVERLAPPED,
    TIME_WARNING_CODE_RECORDED_OUTSIDE_JOB,
  ];

  static final $core.List<TimeWarningCode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static TimeWarningCode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TimeWarningCode._(super.value, super.name);
}

class WaveformNormalize extends $pb.ProtobufEnum {
  /// = 원본. 파일마다 시리즈 하나, 시각은 패스 시작 기준. 채널 이름은 여기서도 표준 이름(기본 형식 CSV의 이름)
  /// current_A·voltage_V·wire_speed_m_min·rpm·omega_deg_s·theta_rel_deg(예전 상대각)로 통일된다(예전 파일에는 전류_A 등으로
  /// 적혀 있다). 기본 형식의 절대각은 theta_deg. IMU는 앞·뒤를 이름으로 구분한다: imu_front_acc_x~imu_back_gyro_z.
  static const WaveformNormalize WAVEFORM_NORMALIZE_UNSPECIFIED =
      WaveformNormalize._(
          0, _omitEnumNames ? '' : 'WAVEFORM_NORMALIZE_UNSPECIFIED');

  /// 비교 파형을 대상 파형의 시간축에 DTW로 맞춘다(DTW 서버 호출, 저장 안 함 — 채널마다 따로 맞춤). 비교 패스가 있을 때만 쓰인다.
  /// 대상·비교 모두 시리즈 하나로 온다(파일들을 한 격자로 모은 것, asset_id 없음). 대상은 그대로이고 비교가 대상의
  /// 시간축에 맞춰져, 두 시리즈는 시각·길이가 같다. 정렬은 원본 간격(30fps)으로 하고 max_points로 줄이는 것은 맞춘 뒤다.
  /// 용접 채널 current_A·voltage_V·wire_speed_m_min·rpm은 항상 들어 있고, 그 밖의 채널(IMU
  /// 자이로 등)은 channels에 적은 것만 맞춰 준다(두 패스에 다 있는 채널만 온다) — 이름은 원본 보기와 같다.
  static const WaveformNormalize WAVEFORM_NORMALIZE_DTW =
      WaveformNormalize._(1, _omitEnumNames ? '' : 'WAVEFORM_NORMALIZE_DTW');

  static const $core.List<WaveformNormalize> values = <WaveformNormalize>[
    WAVEFORM_NORMALIZE_UNSPECIFIED,
    WAVEFORM_NORMALIZE_DTW,
  ];

  static final $core.List<WaveformNormalize?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static WaveformNormalize? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const WaveformNormalize._(super.value, super.name);
}

class AssetTimeBasis extends $pb.ProtobufEnum {
  static const AssetTimeBasis ASSET_TIME_BASIS_UNSPECIFIED =
      AssetTimeBasis._(0, _omitEnumNames ? '' : 'ASSET_TIME_BASIS_UNSPECIFIED');
  static const AssetTimeBasis ASSET_TIME_BASIS_COLLECTED =
      AssetTimeBasis._(1, _omitEnumNames ? '' : 'ASSET_TIME_BASIS_COLLECTED');
  static const AssetTimeBasis ASSET_TIME_BASIS_RECORDED =
      AssetTimeBasis._(2, _omitEnumNames ? '' : 'ASSET_TIME_BASIS_RECORDED');

  static const $core.List<AssetTimeBasis> values = <AssetTimeBasis>[
    ASSET_TIME_BASIS_UNSPECIFIED,
    ASSET_TIME_BASIS_COLLECTED,
    ASSET_TIME_BASIS_RECORDED,
  ];

  static final $core.List<AssetTimeBasis?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static AssetTimeBasis? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const AssetTimeBasis._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
