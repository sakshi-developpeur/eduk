class GetAllTeacherLeaveById {
  int? leaveId;
  int? teacherId;
  String? status;
  String? fromDate;
  String? toDate;
  int? noOfDays;
  String? teacherName;
  String? reason;
  String? leaveType;
  String? requestDate;
  int? leaveTypeId;

  GetAllTeacherLeaveById({
    this.leaveId,
    this.teacherId,
    this.status,
    this.fromDate,
    this.toDate,
    this.noOfDays,
    this.teacherName,
    this.reason,
    this.leaveType,
    this.requestDate,
    this.leaveTypeId,
  });

  GetAllTeacherLeaveById.fromJson(Map<String, dynamic> json) {
    leaveId = json['leaveId'];
    teacherId = json['teacherId'];
    status = json['status'];
    fromDate = json['fromDate'];
    toDate = json['toDate'];
    noOfDays = json['noOfDays'];
    teacherName = json['teacherName'];
    reason = json['reason'];
    leaveType = json['leaveType'];
    requestDate = json['requestDate'];
    leaveTypeId = json['leaveTypeId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['leaveId'] = leaveId;
    data['teacherId'] = teacherId;
    data['status'] = status;
    data['fromDate'] = fromDate;
    data['toDate'] = toDate;
    data['noOfDays'] = noOfDays;
    data['teacherName'] = teacherName;
    data['reason'] = reason;
    data['leaveType'] = leaveType;
    data['requestDate'] = requestDate;
    data['leaveTypeId'] = leaveTypeId;
    return data;
  }
}

class GetAllTeacherLeaveType {
  int? leaveTypeId;
  String? leaveType;
  int? noOfDays;
  int? monthlyPaidLeave;

  GetAllTeacherLeaveType({
    this.leaveTypeId,
    this.leaveType,
    this.noOfDays,
    this.monthlyPaidLeave,
  });

  GetAllTeacherLeaveType.fromJson(Map<String, dynamic> json) {
    leaveTypeId = json['leaveTypeId'];
    leaveType = json['leaveType'];
    noOfDays = json['noOfDays'];
    monthlyPaidLeave = json['monthlyPaidLeave'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['leaveTypeId'] = leaveTypeId;
    data['leaveType'] = leaveType;
    data['noOfDays'] = noOfDays;
    data['monthlyPaidLeave'] = monthlyPaidLeave;
    return data;
  }

  @override
  String toString() {
    return leaveType ?? '';
  }
}
