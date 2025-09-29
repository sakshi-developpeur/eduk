class NoticeModel {
  int? noticeId;
  String? title;
  String? content;
  String? status;

  NoticeModel({this.noticeId, this.title, this.content, this.status});

  NoticeModel.fromJson(Map<String, dynamic> json) {
    noticeId = json['noticeId'];
    title = json['title'];
    content = json['content'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['noticeId'] = noticeId;
    data['title'] = title;
    data['content'] = content;
    data['status'] = status;
    return data;
  }
}

class EventModel {
  int? eventId;
  String? title;
  String? type;
  String? date;
  String? time;
  String? description;
  String? status;

  EventModel({
    this.eventId,
    this.title,
    this.type,
    this.date,
    this.time,
    this.description,
    this.status,
  });

  EventModel.fromJson(Map<String, dynamic> json) {
    eventId = json['eventId'];
    title = json['title'];
    type = json['type'];
    date = json['date'];
    time = json['time'];
    description = json['description'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['eventId'] = eventId;
    data['title'] = title;
    data['type'] = type;
    data['date'] = date;
    data['time'] = time;
    data['description'] = description;
    data['status'] = status;
    return data;
  }
}

class ComplaintModel {
  int? id;
  String? title;
  String? description;
  String? category;
  String? status;
  String? priority;
  String? date;
  String? time;
  String? studentId;
  String? studentName;
  String? assignedTo;
  String? response;
  String? imageUrl;
  List<String>? attachments;

  ComplaintModel({
    this.id,
    this.title,
    this.description,
    this.category,
    this.status,
    this.priority,
    this.date,
    this.time,
    this.studentId,
    this.studentName,
    this.assignedTo,
    this.response,
    this.imageUrl,
    this.attachments,
  });

  ComplaintModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    category = json['category'];
    status = json['status'];
    priority = json['priority'];
    date = json['date'];
    time = json['time'];
    studentId = json['studentId']?.toString();
    studentName = json['studentName'];
    assignedTo = json['assignedTo'];
    response = json['response'];
    imageUrl = json['imageUrl'];
    attachments = json['attachments'] != null
        ? List<String>.from(json['attachments'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['description'] = description;
    data['category'] = category;
    data['status'] = status;
    data['priority'] = priority;
    data['date'] = date;
    data['time'] = time;
    data['studentId'] = studentId;
    data['studentName'] = studentName;
    data['assignedTo'] = assignedTo;
    data['response'] = response;
    data['imageUrl'] = imageUrl;
    data['attachments'] = attachments;
    return data;
  }
}

class LeaveModel {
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

  LeaveModel({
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

  LeaveModel.fromJson(Map<String, dynamic> json) {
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

class DashboardStatsModel {
  int? totalStudents;
  int? totalTeachers;
  int? totalClasses;
  int? totalEvents;
  int? totalVendors;
  int? attendancePercentage;
  int? pendingComplaints;
  int? totalFees;
  int? paidFees;
  int? pendingFees;

  DashboardStatsModel({
    this.totalStudents,
    this.totalTeachers,
    this.totalClasses,
    this.totalEvents,
    this.totalVendors,
    this.attendancePercentage,
    this.pendingComplaints,
    this.totalFees,
    this.paidFees,
    this.pendingFees,
  });

  DashboardStatsModel.fromJson(Map<String, dynamic> json) {
    totalStudents = json['totalStudents'];
    totalTeachers = json['totalTeachers'];
    totalClasses = json['totalClasses'];
    totalEvents = json['totalEvents'];
    totalVendors = json['totalVendors'];
    attendancePercentage = json['attendancePercentage'];
    pendingComplaints = json['pendingComplaints'];
    totalFees = json['totalFees'];
    paidFees = json['paidFees'];
    pendingFees = json['pendingFees'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['totalStudents'] = totalStudents;
    data['totalTeachers'] = totalTeachers;
    data['totalClasses'] = totalClasses;
    data['totalEvents'] = totalEvents;
    data['totalVendors'] = totalVendors;
    data['attendancePercentage'] = attendancePercentage;
    data['pendingComplaints'] = pendingComplaints;
    data['totalFees'] = totalFees;
    data['paidFees'] = paidFees;
    data['pendingFees'] = pendingFees;
    return data;
  }
}
