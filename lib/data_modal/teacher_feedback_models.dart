class TeacherFeedbackModel {
  int? feedbackId;
  String? teacherName;
  String? email;
  String? contact;
  String? position;
  String? description;
  String? departmentName;
  String? interviewDate;
  String? interviewTime;
  String? interviewMode;
  String? interviewDuration;
  String? interviewrName;
  String? designationName;
  String? hrName;
  int? teacherId;

  TeacherFeedbackModel({
    this.feedbackId,
    this.teacherName,
    this.email,
    this.contact,
    this.position,
    this.description,
    this.departmentName,
    this.interviewDate,
    this.interviewTime,
    this.interviewMode,
    this.interviewDuration,
    this.interviewrName,
    this.designationName,
    this.hrName,
    this.teacherId,
  });

  TeacherFeedbackModel.fromJson(Map<String, dynamic> json) {
    feedbackId = json['feedbackId'];
    teacherName = json['teacherName'];
    email = json['email'];
    contact = json['contact'];
    position = json['position'];
    description = json['description'];
    departmentName = json['departmentName'];
    interviewDate = json['interviewDate'];
    interviewTime = json['interviewTime'];
    interviewMode = json['interviewMode'];
    interviewDuration = json['interviewDuration'];
    interviewrName = json['interviewrName'];
    designationName = json['designationName'];
    hrName = json['hrName'];
    teacherId = json['teacherId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['feedbackId'] = feedbackId ?? 0;
    data['teacherName'] = teacherName ?? '';
    data['email'] = email ?? '';
    data['contact'] = contact ?? '';
    data['position'] = position ?? '';
    data['description'] = description ?? '';
    data['departmentName'] = departmentName ?? '';
    data['interviewDate'] = interviewDate ?? '';
    data['interviewTime'] = interviewTime ?? '';
    data['interviewMode'] = interviewMode ?? '';
    data['interviewDuration'] = interviewDuration ?? '';
    data['interviewrName'] = interviewrName ?? '';
    data['designationName'] = designationName ?? '';
    data['hrName'] = hrName ?? '';
    data['teacherId'] = teacherId ?? 0;
    return data;
  }

  // Computed properties
  String get displayTeacherName => teacherName ?? 'Unknown Teacher';
  String get displayEmail => email ?? 'No email provided';
  String get displayContact => contact ?? 'No contact provided';
  String get displayPosition => position ?? 'No position specified';
  String get displayDescription => description ?? 'No description provided';
  String get displayDepartment => departmentName ?? 'No department specified';
  String get displayInterviewDate => interviewDate ?? 'No date set';
  String get displayInterviewTime => interviewTime ?? 'No time set';
  String get displayInterviewMode => interviewMode ?? 'No mode specified';
  String get displayInterviewDuration =>
      interviewDuration ?? 'No duration specified';
  String get displayInterviewerName =>
      interviewrName ?? 'No interviewer specified';
  String get displayDesignation =>
      designationName ?? 'No designation specified';
  String get displayHrName => hrName ?? 'No HR specified';
}

class TeacherFeedbackFormData {
  String teacherName;
  String email;
  String contact;
  String position;
  String description;
  String departmentName;
  String interviewDate;
  String interviewTime;
  String interviewMode;
  String interviewDuration;
  String interviewrName;
  String designationName;
  String hrName;
  int teacherId;

  TeacherFeedbackFormData({
    this.teacherName = '',
    this.email = '',
    this.contact = '',
    this.position = '',
    this.description = '',
    this.departmentName = '',
    this.interviewDate = '',
    this.interviewTime = '',
    this.interviewMode = '',
    this.interviewDuration = '',
    this.interviewrName = '',
    this.designationName = '',
    this.hrName = '',
    this.teacherId = 0,
  });

  Map<String, dynamic> toJson() {
    return {
      'feedbackId': 0,
      'teacherName': teacherName,
      'email': email,
      'contact': contact,
      'position': position,
      'description': description,
      'departmentName': departmentName,
      'interviewDate': interviewDate,
      'interviewTime': interviewTime,
      'interviewMode': interviewMode,
      'interviewDuration': interviewDuration,
      'interviewrName': interviewrName,
      'designationName': designationName,
      'hrName': hrName,
      'teacherId': teacherId,
    };
  }

  bool get isValid {
    return teacherName.trim().isNotEmpty &&
        email.trim().isNotEmpty &&
        contact.trim().isNotEmpty &&
        position.trim().isNotEmpty &&
        description.trim().isNotEmpty &&
        departmentName.trim().isNotEmpty &&
        interviewDate.trim().isNotEmpty &&
        interviewTime.trim().isNotEmpty &&
        interviewMode.trim().isNotEmpty &&
        interviewDuration.trim().isNotEmpty &&
        interviewrName.trim().isNotEmpty &&
        designationName.trim().isNotEmpty &&
        hrName.trim().isNotEmpty &&
        teacherId > 0;
  }

  void clear() {
    teacherName = '';
    email = '';
    contact = '';
    position = '';
    description = '';
    departmentName = '';
    interviewDate = '';
    interviewTime = '';
    interviewMode = '';
    interviewDuration = '';
    interviewrName = '';
    designationName = '';
    hrName = '';
    teacherId = 0;
  }

  void setDataFromTeacher(dynamic teacher) {
    teacherName = teacher.fullName ?? '';
    email = teacher.email ?? '';
    contact = teacher.contact ?? '';
    teacherId = teacher.teacherId ?? 0;
    // Leave other fields empty for user to fill
  }
}

// Interview mode options
class InterviewMode {
  static const String online = 'Online';
  static const String offline = 'Offline';
  static const String hybrid = 'Hybrid';

  static const List<String> allModes = [online, offline, hybrid];
}

// Department options
class DepartmentOptions {
  static const List<String> departments = [
    'Computer Science',
    'Mathematics',
    'Physics',
    'Chemistry',
    'Biology',
    'English',
    'History',
    'Geography',
    'Economics',
    'Commerce',
    'Physical Education',
    'Art',
    'Music',
    'Other',
  ];
}
