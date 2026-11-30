/// Response models for the Treasury Yields API.

/// API Response wrapper.
class TreasuryyieldsResponse {
  final String status;
  final dynamic error;
  final TreasuryyieldsData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  TreasuryyieldsResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory TreasuryyieldsResponse.fromJson(Map<String, dynamic> json) => TreasuryyieldsResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? TreasuryyieldsData.fromJson(json['data']) : null,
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

/// Response data for the Treasury Yields API.

class TreasuryyieldsData {
  String? date;
  Map<String, num>? yields;
  Map<String, num>? realYields;
  num? bills;
  num? notes;
  num? bonds;
  num? tips;
  num? frn;
  TreasuryyieldsDataChanges? changes;
  num? spread10yr2yr;
  num? spread10yr3mo;
  num? spread30yr5yr;
  num? spread5yr2yr;
  bool? inverted10yr2yr;
  bool? inverted10yr3mo;
  String? curveShape;
  Map<String, num>? breakevenInflation;

  TreasuryyieldsData({
    this.date,
    this.yields,
    this.realYields,
    this.bills,
    this.notes,
    this.bonds,
    this.tips,
    this.frn,
    this.changes,
    this.spread10yr2yr,
    this.spread10yr3mo,
    this.spread30yr5yr,
    this.spread5yr2yr,
    this.inverted10yr2yr,
    this.inverted10yr3mo,
    this.curveShape,
    this.breakevenInflation,
  });

  factory TreasuryyieldsData.fromJson(Map<String, dynamic> json) => TreasuryyieldsData(
      date: json['date'],
      yields: json['yields'] == null ? null : (json['yields'] as Map).map((k0, e0) => MapEntry(k0 as String, e0 as num)),
      realYields: json['realYields'] == null ? null : (json['realYields'] as Map).map((k0, e0) => MapEntry(k0 as String, e0 as num)),
      bills: json['bills'],
      notes: json['notes'],
      bonds: json['bonds'],
      tips: json['tips'],
      frn: json['frn'],
      changes: json['changes'] != null ? TreasuryyieldsDataChanges.fromJson(json['changes']) : null,
      spread10yr2yr: json['spread10yr2yr'],
      spread10yr3mo: json['spread10yr3mo'],
      spread30yr5yr: json['spread30yr5yr'],
      spread5yr2yr: json['spread5yr2yr'],
      inverted10yr2yr: json['inverted10yr2yr'],
      inverted10yr3mo: json['inverted10yr3mo'],
      curveShape: json['curveShape'],
      breakevenInflation: json['breakevenInflation'] == null ? null : (json['breakevenInflation'] as Map).map((k0, e0) => MapEntry(k0 as String, e0 as num)),
    );
}

class TreasuryyieldsDataChanges {
  TreasuryyieldsDataChangesBills? bills;
  TreasuryyieldsDataChangesNotes? notes;
  TreasuryyieldsDataChangesBonds? bonds;
  TreasuryyieldsDataChangesTips? tips;
  TreasuryyieldsDataChangesFrn? frn;
  TreasuryyieldsDataChanges1mo? n1mo;
  TreasuryyieldsDataChanges3mo? n3mo;
  TreasuryyieldsDataChanges6mo? n6mo;
  TreasuryyieldsDataChanges1yr? n1yr;
  TreasuryyieldsDataChanges2yr? n2yr;
  TreasuryyieldsDataChanges3yr? n3yr;
  TreasuryyieldsDataChanges5yr? n5yr;
  TreasuryyieldsDataChanges7yr? n7yr;
  TreasuryyieldsDataChanges10yr? n10yr;
  TreasuryyieldsDataChanges20yr? n20yr;
  TreasuryyieldsDataChanges30yr? n30yr;

  TreasuryyieldsDataChanges({
    this.bills,
    this.notes,
    this.bonds,
    this.tips,
    this.frn,
    this.n1mo,
    this.n3mo,
    this.n6mo,
    this.n1yr,
    this.n2yr,
    this.n3yr,
    this.n5yr,
    this.n7yr,
    this.n10yr,
    this.n20yr,
    this.n30yr,
  });

  factory TreasuryyieldsDataChanges.fromJson(Map<String, dynamic> json) => TreasuryyieldsDataChanges(
      bills: json['bills'] != null ? TreasuryyieldsDataChangesBills.fromJson(json['bills']) : null,
      notes: json['notes'] != null ? TreasuryyieldsDataChangesNotes.fromJson(json['notes']) : null,
      bonds: json['bonds'] != null ? TreasuryyieldsDataChangesBonds.fromJson(json['bonds']) : null,
      tips: json['tips'] != null ? TreasuryyieldsDataChangesTips.fromJson(json['tips']) : null,
      frn: json['frn'] != null ? TreasuryyieldsDataChangesFrn.fromJson(json['frn']) : null,
      n1mo: json['1mo'] != null ? TreasuryyieldsDataChanges1mo.fromJson(json['1mo']) : null,
      n3mo: json['3mo'] != null ? TreasuryyieldsDataChanges3mo.fromJson(json['3mo']) : null,
      n6mo: json['6mo'] != null ? TreasuryyieldsDataChanges6mo.fromJson(json['6mo']) : null,
      n1yr: json['1yr'] != null ? TreasuryyieldsDataChanges1yr.fromJson(json['1yr']) : null,
      n2yr: json['2yr'] != null ? TreasuryyieldsDataChanges2yr.fromJson(json['2yr']) : null,
      n3yr: json['3yr'] != null ? TreasuryyieldsDataChanges3yr.fromJson(json['3yr']) : null,
      n5yr: json['5yr'] != null ? TreasuryyieldsDataChanges5yr.fromJson(json['5yr']) : null,
      n7yr: json['7yr'] != null ? TreasuryyieldsDataChanges7yr.fromJson(json['7yr']) : null,
      n10yr: json['10yr'] != null ? TreasuryyieldsDataChanges10yr.fromJson(json['10yr']) : null,
      n20yr: json['20yr'] != null ? TreasuryyieldsDataChanges20yr.fromJson(json['20yr']) : null,
      n30yr: json['30yr'] != null ? TreasuryyieldsDataChanges30yr.fromJson(json['30yr']) : null,
    );
}

class TreasuryyieldsDataChangesBills {
  num? change1d;
  String? direction;

  TreasuryyieldsDataChangesBills({
    this.change1d,
    this.direction,
  });

  factory TreasuryyieldsDataChangesBills.fromJson(Map<String, dynamic> json) => TreasuryyieldsDataChangesBills(
      change1d: json['change1d'],
      direction: json['direction'],
    );
}

class TreasuryyieldsDataChangesNotes {
  num? change1d;
  String? direction;

  TreasuryyieldsDataChangesNotes({
    this.change1d,
    this.direction,
  });

  factory TreasuryyieldsDataChangesNotes.fromJson(Map<String, dynamic> json) => TreasuryyieldsDataChangesNotes(
      change1d: json['change1d'],
      direction: json['direction'],
    );
}

class TreasuryyieldsDataChangesBonds {
  num? change1d;
  String? direction;

  TreasuryyieldsDataChangesBonds({
    this.change1d,
    this.direction,
  });

  factory TreasuryyieldsDataChangesBonds.fromJson(Map<String, dynamic> json) => TreasuryyieldsDataChangesBonds(
      change1d: json['change1d'],
      direction: json['direction'],
    );
}

class TreasuryyieldsDataChangesTips {
  num? change1d;
  String? direction;

  TreasuryyieldsDataChangesTips({
    this.change1d,
    this.direction,
  });

  factory TreasuryyieldsDataChangesTips.fromJson(Map<String, dynamic> json) => TreasuryyieldsDataChangesTips(
      change1d: json['change1d'],
      direction: json['direction'],
    );
}

class TreasuryyieldsDataChangesFrn {
  num? change1d;
  String? direction;

  TreasuryyieldsDataChangesFrn({
    this.change1d,
    this.direction,
  });

  factory TreasuryyieldsDataChangesFrn.fromJson(Map<String, dynamic> json) => TreasuryyieldsDataChangesFrn(
      change1d: json['change1d'],
      direction: json['direction'],
    );
}

class TreasuryyieldsDataChanges1mo {
  num? change1d;
  String? direction;

  TreasuryyieldsDataChanges1mo({
    this.change1d,
    this.direction,
  });

  factory TreasuryyieldsDataChanges1mo.fromJson(Map<String, dynamic> json) => TreasuryyieldsDataChanges1mo(
      change1d: json['change1d'],
      direction: json['direction'],
    );
}

class TreasuryyieldsDataChanges3mo {
  num? change1d;
  String? direction;

  TreasuryyieldsDataChanges3mo({
    this.change1d,
    this.direction,
  });

  factory TreasuryyieldsDataChanges3mo.fromJson(Map<String, dynamic> json) => TreasuryyieldsDataChanges3mo(
      change1d: json['change1d'],
      direction: json['direction'],
    );
}

class TreasuryyieldsDataChanges6mo {
  num? change1d;
  String? direction;

  TreasuryyieldsDataChanges6mo({
    this.change1d,
    this.direction,
  });

  factory TreasuryyieldsDataChanges6mo.fromJson(Map<String, dynamic> json) => TreasuryyieldsDataChanges6mo(
      change1d: json['change1d'],
      direction: json['direction'],
    );
}

class TreasuryyieldsDataChanges1yr {
  num? change1d;
  String? direction;

  TreasuryyieldsDataChanges1yr({
    this.change1d,
    this.direction,
  });

  factory TreasuryyieldsDataChanges1yr.fromJson(Map<String, dynamic> json) => TreasuryyieldsDataChanges1yr(
      change1d: json['change1d'],
      direction: json['direction'],
    );
}

class TreasuryyieldsDataChanges2yr {
  num? change1d;
  String? direction;

  TreasuryyieldsDataChanges2yr({
    this.change1d,
    this.direction,
  });

  factory TreasuryyieldsDataChanges2yr.fromJson(Map<String, dynamic> json) => TreasuryyieldsDataChanges2yr(
      change1d: json['change1d'],
      direction: json['direction'],
    );
}

class TreasuryyieldsDataChanges3yr {
  num? change1d;
  String? direction;

  TreasuryyieldsDataChanges3yr({
    this.change1d,
    this.direction,
  });

  factory TreasuryyieldsDataChanges3yr.fromJson(Map<String, dynamic> json) => TreasuryyieldsDataChanges3yr(
      change1d: json['change1d'],
      direction: json['direction'],
    );
}

class TreasuryyieldsDataChanges5yr {
  num? change1d;
  String? direction;

  TreasuryyieldsDataChanges5yr({
    this.change1d,
    this.direction,
  });

  factory TreasuryyieldsDataChanges5yr.fromJson(Map<String, dynamic> json) => TreasuryyieldsDataChanges5yr(
      change1d: json['change1d'],
      direction: json['direction'],
    );
}

class TreasuryyieldsDataChanges7yr {
  num? change1d;
  String? direction;

  TreasuryyieldsDataChanges7yr({
    this.change1d,
    this.direction,
  });

  factory TreasuryyieldsDataChanges7yr.fromJson(Map<String, dynamic> json) => TreasuryyieldsDataChanges7yr(
      change1d: json['change1d'],
      direction: json['direction'],
    );
}

class TreasuryyieldsDataChanges10yr {
  num? change1d;
  String? direction;

  TreasuryyieldsDataChanges10yr({
    this.change1d,
    this.direction,
  });

  factory TreasuryyieldsDataChanges10yr.fromJson(Map<String, dynamic> json) => TreasuryyieldsDataChanges10yr(
      change1d: json['change1d'],
      direction: json['direction'],
    );
}

class TreasuryyieldsDataChanges20yr {
  num? change1d;
  String? direction;

  TreasuryyieldsDataChanges20yr({
    this.change1d,
    this.direction,
  });

  factory TreasuryyieldsDataChanges20yr.fromJson(Map<String, dynamic> json) => TreasuryyieldsDataChanges20yr(
      change1d: json['change1d'],
      direction: json['direction'],
    );
}

class TreasuryyieldsDataChanges30yr {
  num? change1d;
  String? direction;

  TreasuryyieldsDataChanges30yr({
    this.change1d,
    this.direction,
  });

  factory TreasuryyieldsDataChanges30yr.fromJson(Map<String, dynamic> json) => TreasuryyieldsDataChanges30yr(
      change1d: json['change1d'],
      direction: json['direction'],
    );
}

class TreasuryyieldsRequest {
  String? date;
  String? type;

  TreasuryyieldsRequest({
    this.date,
    this.type,
  });

  Map<String, dynamic> toJson() => {
      if (date != null) 'date': date,
      if (type != null) 'type': type,
    };
}
