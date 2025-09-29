class GetAllStudentComplain {
  int? complaintId;
  String? category;
  String? subject;
  String? description;
  String? incidentDate;
  String? actionTaken;
  int? classId;
  int? teacherId;
  int? sectionId;
  int? studentId;
  int? streamId;
  String? className;
  String? sectionName;
  String? studentName;
  String? streamName;

  GetAllStudentComplain({
    this.complaintId,
    this.category,
    this.subject,
    this.description,
    this.incidentDate,
    this.actionTaken,
    this.classId,
    this.teacherId,
    this.sectionId,
    this.studentId,
    this.streamId,
    this.className,
    this.sectionName,
    this.studentName,
    this.streamName,
  });

  GetAllStudentComplain.fromJson(Map<String, dynamic> json) {
    complaintId = json['complaintId'];
    category = json['category'];
    subject = json['subject'];
    description = json['description'];
    incidentDate = json['incidentDate'];
    actionTaken = json['actionTaken'];
    classId = json['classId'];
    teacherId = json['teacherId'];
    sectionId = json['sectionId'];
    studentId = json['studentId'];
    streamId = json['streamId'];
    className = json['className'];
    sectionName = json['sectionName'];
    studentName = json['studentName'];
    streamName = json['streamName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['complaintId'] = complaintId;
    data['category'] = category;
    data['subject'] = subject;
    data['description'] = description;
    data['incidentDate'] = incidentDate;
    data['actionTaken'] = actionTaken;
    data['classId'] = classId;
    data['teacherId'] = teacherId;
    data['sectionId'] = sectionId;
    data['studentId'] = studentId;
    data['streamId'] = streamId;
    data['className'] = className;
    data['sectionName'] = sectionName;
    data['studentName'] = studentName;
    data['streamName'] = streamName;
    return data;
  }
}
