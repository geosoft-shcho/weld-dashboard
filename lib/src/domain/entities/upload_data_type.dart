enum UploadDataTypePlacement { recorded, anchorStart }

/// 업로드 창에서 고르는 데이터 유형(`ListDataTypes`).
class UploadDataType {
  const UploadDataType({
    required this.dataTypeId,
    required this.dataTypeName,
    this.matchFileName = '',
    this.matchKindName = '',
    this.placement = UploadDataTypePlacement.recorded,
    this.inactive = false,
  });

  final String dataTypeId;
  final String dataTypeName;
  final String matchFileName;
  final String matchKindName;
  final UploadDataTypePlacement placement;
  final bool inactive;

  bool get isAnchorStart => placement == UploadDataTypePlacement.anchorStart;
}
