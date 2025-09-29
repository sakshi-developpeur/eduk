class LeaveModel {
  final int leaveTypeId;
  final String leaveType;
  final int noOfDays;
  final int monthlyPaidLeave;

  LeaveModel({
    required this.leaveTypeId,
    required this.leaveType,
    required this.noOfDays,
    required this.monthlyPaidLeave,
  });

  factory LeaveModel.fromJson(Map<String, dynamic> json) {
    return LeaveModel(
      leaveTypeId: json['leaveTypeId'],
      leaveType: json['leaveType'] ?? '',
      noOfDays: json['noOfDays'] ?? 0,
      monthlyPaidLeave: json['monthlyPaidLeave'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'leaveTypeId': leaveTypeId,
      'leaveType': leaveType,
      'noOfDays': noOfDays,
      'monthlyPaidLeave': monthlyPaidLeave,
    };
  }
}


