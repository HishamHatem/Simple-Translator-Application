import 'dart:convert';

TranslateModel translateModelFromJson(String str) =>
    TranslateModel.fromJson(json.decode(str));

String translateModelToJson(TranslateModel data) => json.encode(data.toJson());

class TranslateModel {
  final ResponseData responseData;
  final bool quotaFinished;
  final dynamic mtLangSupported;
  final String responseDetails;
  final int responseStatus;
  final dynamic responderId;
  final dynamic exceptionCode;
  final List<Match> matches;

  TranslateModel({
    required this.responseData,
    required this.quotaFinished,
    required this.mtLangSupported,
    required this.responseDetails,
    required this.responseStatus,
    required this.responderId,
    required this.exceptionCode,
    required this.matches,
  });

  factory TranslateModel.fromJson(Map<String, dynamic> json) => TranslateModel(
    responseData: json["responseData"] != null
        ? ResponseData.fromJson(json["responseData"])
        : ResponseData(translatedText: '', match: 0.0),
    quotaFinished: json["quotaFinished"] is bool
        ? json["quotaFinished"]
        : json["quotaFinished"].toString().toLowerCase() == 'true',
    mtLangSupported: json["mtLangSupported"],
    responseDetails: json["responseDetails"]?.toString() ?? '',
    responseStatus: json["responseStatus"] is int
        ? json["responseStatus"]
        : int.tryParse(json["responseStatus"].toString()) ?? 0,
    responderId: json["responderId"],
    exceptionCode: json["exception_code"],
    matches: (json["matches"] is List)
        ? List<Match>.from(json["matches"].map((x) => Match.fromJson(x)))
        : [],
  );

  Map<String, dynamic> toJson() => {
    "responseData": responseData.toJson(),
    "quotaFinished": quotaFinished,
    "mtLangSupported": mtLangSupported,
    "responseDetails": responseDetails,
    "responseStatus": responseStatus,
    "responderId": responderId,
    "exception_code": exceptionCode,
    "matches": List<dynamic>.from(matches.map((x) => x.toJson())),
  };
}

class Match {
  final String id;
  final String segment;
  final String translation;
  final String source;
  final String target;
  final String quality;
  final String reference;
  final int usageCount;
  final String subject;
  final String createdBy;
  final String lastUpdatedBy;
  final DateTime? createDate;
  final DateTime? lastUpdateDate;
  final double match;
  final int penalty;

  Match({
    required this.id,
    required this.segment,
    required this.translation,
    required this.source,
    required this.target,
    required this.quality,
    required this.reference,
    required this.usageCount,
    required this.subject,
    required this.createdBy,
    required this.lastUpdatedBy,
    required this.createDate,
    required this.lastUpdateDate,
    required this.match,
    required this.penalty,
  });

  factory Match.fromJson(Map<String, dynamic> json) => Match(
    id: json["id"]?.toString() ?? '',
    segment: json["segment"]?.toString() ?? '',
    translation: json["translation"]?.toString() ?? '',
    source: json["source"]?.toString() ?? '',
    target: json["target"]?.toString() ?? '',
    quality: json["quality"]?.toString() ?? '',
    reference: json["reference"]?.toString() ?? '',
    usageCount: (json["usage-count"] is int)
        ? json["usage-count"]
        : int.tryParse(json["usage-count"]?.toString() ?? '0') ?? 0,
    subject: json["subject"]?.toString() ?? '',
    createdBy: json["created-by"]?.toString() ?? '',
    lastUpdatedBy: json["last-updated-by"]?.toString() ?? '',
    createDate: json["create-date"] != null
        ? DateTime.tryParse(json["create-date"].toString())
        : null,
    lastUpdateDate: json["last-update-date"] != null
        ? DateTime.tryParse(json["last-update-date"].toString())
        : null,
    match: (json["match"] is num)
        ? (json["match"] as num).toDouble()
        : double.tryParse(json["match"]?.toString() ?? '0') ?? 0.0,
    penalty: (json["penalty"] is int)
        ? json["penalty"]
        : int.tryParse(json["penalty"]?.toString() ?? '0') ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "segment": segment,
    "translation": translation,
    "source": source,
    "target": target,
    "quality": quality,
    "reference": reference,
    "usage-count": usageCount,
    "subject": subject,
    "created-by": createdBy,
    "last-updated-by": lastUpdatedBy,
    "create-date": createDate?.toIso8601String(),
    "last-update-date": lastUpdateDate?.toIso8601String(),
    "match": match,
    "penalty": penalty,
  };
}

class ResponseData {
  final String translatedText;
  final double match;

  ResponseData({required this.translatedText, required this.match});

  factory ResponseData.fromJson(Map<String, dynamic> json) => ResponseData(
    translatedText: json["translatedText"]?.toString() ?? '',
    match: (json["match"] is num)
        ? (json["match"] as num).toDouble()
        : double.tryParse(json["match"]?.toString() ?? '0') ?? 0.0,
  );

  Map<String, dynamic> toJson() => {
    "translatedText": translatedText,
    "match": match,
  };
}
