/// Response models for the Street Address Parser API.

/// API Response wrapper.
class StreetaddressparserResponse {
  final String status;
  final dynamic error;
  final StreetaddressparserData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  StreetaddressparserResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory StreetaddressparserResponse.fromJson(Map<String, dynamic> json) => StreetaddressparserResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? StreetaddressparserData.fromJson(json['data']) : null,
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

/// Response data for the Street Address Parser API.

class StreetaddressparserData {
  String? address;
  StreetaddressparserDataParsed? parsed;
  StreetaddressparserDataStandardized? standardized;

  StreetaddressparserData({
    this.address,
    this.parsed,
    this.standardized,
  });

  factory StreetaddressparserData.fromJson(Map<String, dynamic> json) => StreetaddressparserData(
      address: json['address'],
      parsed: json['parsed'] != null ? StreetaddressparserDataParsed.fromJson(json['parsed']) : null,
      standardized: json['standardized'] != null ? StreetaddressparserDataStandardized.fromJson(json['standardized']) : null,
    );
}

class StreetaddressparserDataParsed {
  String? streetNumber;
  String? streetType;
  String? streetAddress;
  String? cityName;
  String? stateName;
  String? zipCode;

  StreetaddressparserDataParsed({
    this.streetNumber,
    this.streetType,
    this.streetAddress,
    this.cityName,
    this.stateName,
    this.zipCode,
  });

  factory StreetaddressparserDataParsed.fromJson(Map<String, dynamic> json) => StreetaddressparserDataParsed(
      streetNumber: json['streetNumber'],
      streetType: json['streetType'],
      streetAddress: json['streetAddress'],
      cityName: json['cityName'],
      stateName: json['stateName'],
      zipCode: json['zipCode'],
    );
}

class StreetaddressparserDataStandardized {
  String? addressType;
  String? deliveryLine1;
  String? lastLine;
  dynamic zipPlus4;

  StreetaddressparserDataStandardized({
    this.addressType,
    this.deliveryLine1,
    this.lastLine,
    this.zipPlus4,
  });

  factory StreetaddressparserDataStandardized.fromJson(Map<String, dynamic> json) => StreetaddressparserDataStandardized(
      addressType: json['addressType'],
      deliveryLine1: json['deliveryLine1'],
      lastLine: json['lastLine'],
      zipPlus4: json['zipPlus4'],
    );
}

class StreetaddressparserRequest {
  String address;
  bool? standardize;

  StreetaddressparserRequest({
    required this.address,
    this.standardize,
  });

  Map<String, dynamic> toJson() => {
      'address': address,
      if (standardize != null) 'standardize': standardize,
    };
}
