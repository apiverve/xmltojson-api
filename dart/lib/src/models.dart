/// Response models for the XML to JSON API.

/// API Response wrapper.
class XmltojsonResponse {
  final String status;
  final dynamic error;
  final XmltojsonData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  XmltojsonResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory XmltojsonResponse.fromJson(Map<String, dynamic> json) => XmltojsonResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? XmltojsonData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the XML to JSON API.

class XmltojsonData {
  XmltojsonDataNote? note;

  XmltojsonData({
    this.note,
  });

  factory XmltojsonData.fromJson(Map<String, dynamic> json) => XmltojsonData(
      note: json['note'] != null ? XmltojsonDataNote.fromJson(json['note']) : null,
    );
}

class XmltojsonDataNote {
  List<XmltojsonDataNoteChildrenItem>? children;

  XmltojsonDataNote({
    this.children,
  });

  factory XmltojsonDataNote.fromJson(Map<String, dynamic> json) => XmltojsonDataNote(
      children: (json['children'] as List?)?.map((e) => XmltojsonDataNoteChildrenItem.fromJson(e)).toList(),
    );
}

class XmltojsonDataNoteChildrenItem {
  XmltojsonDataNoteChildrenItemTo? to;

  XmltojsonDataNoteChildrenItem({
    this.to,
  });

  factory XmltojsonDataNoteChildrenItem.fromJson(Map<String, dynamic> json) => XmltojsonDataNoteChildrenItem(
      to: json['to'] != null ? XmltojsonDataNoteChildrenItemTo.fromJson(json['to']) : null,
    );
}

class XmltojsonDataNoteChildrenItemTo {
  String? content;

  XmltojsonDataNoteChildrenItemTo({
    this.content,
  });

  factory XmltojsonDataNoteChildrenItemTo.fromJson(Map<String, dynamic> json) => XmltojsonDataNoteChildrenItemTo(
      content: json['content'],
    );
}

class XmltojsonRequest {
  String xml;

  XmltojsonRequest({
    required this.xml,
  });

  Map<String, dynamic> toJson() => {
      'xml': xml,
    };
}
