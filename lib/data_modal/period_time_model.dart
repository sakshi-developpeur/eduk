class PeriodTimeModel {
  final int periodId;
  final String periodName;
  final String startTime;
  final String endTime;
  final bool isActive;

  PeriodTimeModel({
    required this.periodId,
    required this.periodName,
    required this.startTime,
    required this.endTime,
    required this.isActive,
  });

  factory PeriodTimeModel.fromJson(Map<String, dynamic> json) {
    return PeriodTimeModel(
      periodId: json['periodId'] ?? 0,
      periodName: json['periodName'] ?? '',
      startTime: json['startTime'] ?? '',
      endTime: json['endTime'] ?? '',
      isActive: json['isActive'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'periodId': periodId,
      'periodName': periodName,
      'startTime': startTime,
      'endTime': endTime,
      'isActive': isActive,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PeriodTimeModel &&
        other.periodId == periodId &&
        other.periodName == periodName &&
        other.startTime == startTime &&
        other.endTime == endTime &&
        other.isActive == isActive;
  }

  @override
  int get hashCode {
    return periodId.hashCode ^
        periodName.hashCode ^
        startTime.hashCode ^
        endTime.hashCode ^
        isActive.hashCode;
  }
}



