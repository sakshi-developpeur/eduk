class EndPoints {
  /// auth
  static const String login = 'user/login';
  static const String signUp = 'user/register';

  /// dashboard
  static const String getAllNotices = 'notice/getAllNotice';
  static const String getAllEvents = 'upcomingEvent/getAllEvents';
  static const String getComplaintsByStudentId =
      'complain/getComplainByStudentId';

  /// notice management
  static const String addNotice = 'notice/addNotice';
  static const String updateNotice = 'notice/updateNotice';
  static const String deleteNotice = 'notice/deleteNotice';
  static const String updateNoticeStatus = 'notice/updateNoticeStatus';

  /// teacher feedback
  static const String createTeacherFeedback = 'teacherFeedback/createFeedback';
  static const String getAllTeacherFeedback = 'teacherFeedback/getAllData';

  /// student
  static const String getStudentById = 'student/getStudentById';
  static const String getTimetableByClassSection =
      'classtimetable/getByClassSection';
  static const String getStudentProfile = 'student/getStudentById';
  static const String getStudentAttendance = 'attendance/student';
  static const String getStudentExamResult = 'examResult/student';
  static const String getHomeworkByClassSection =
      'homework/getHomeworkByClassIdAndSectionId';
  static const String getExamDateSheet = 'api/exams/getByClassSection';

  /// student registration
  static const String getAllClasses = 'classmaster/getAllClass';
  static const String getSectionsByClassId =
      'sectionmaster/getSectionByClassId';
 
  static const String getAllTransport = 'transportMaster/getAllTransport';
  static const String saveStudent = 'student/saveStudent';
  static const String uploadStudentDocument = 'student/uploadStudentDocument';

  /// teacher salary
  // static const String getAllTeachersSalary = 'teacher/getAllTeacher';
  static const String getTeacherByID = 'teacher/getTeacherById';
  static const String getAllTeachersSalary = 'teacher/getAllTeacherSalary';

  /// student record
  static const String getStudentsByClassAndSection =
      'student/getStudentByClassAndSectionId';

  /// expenses
  static const String getAllExpenses = 'addExpense/getAllExpense';
  static const String addExpense = 'addExpense/addExpense';
  static const String updateExpense = 'addExpense/updateExpense';
  static const String deleteExpense = 'addExpense/deleteExpense';

  /// leave management
  static const String getAllTeacherLeaves = 'leave/getAllTeacherLeave';
  static const String updateLeaveStatus = 'leave/updateLeaveStatus';

  /// staff management
  static const String getAllTeachers = 'teacher/getAllTeacher';
  static const String getAllStudents = 'student/getAllStudent';
  static const String saveTeacher = 'teacher/save';
  static const String updateTeacher = 'teacher/updateTeacher';
  static const String updateTeacherRole = 'teacher/updateTeacherRole';
  static const String uploadTeacherDocument = 'teacher/uploadTeacherDocument';

  /// vendor management
  static const String getAllVendors = 'vendor/getAllVendor';
  static const String saveVendor = 'vendor/saveVendor';
  static const String updateVendor = 'vendor/updateVendor';
  static const String deleteVendor = 'vendor/deleteVendor';
  static const String uploadVendorDocument = 'vendor/uploadVendorDocument';

  /// teacher attendance management
  static const String getAllTeacherAttendance = 'api/teacher-attendance/all';
  static const String markTeacherAttendance = 'api/teacher-attendance/mark';
  static const String searchAttendance = 'attendance/search';

  /// events management
  static const String addEvent = 'upcomingEvent/addEvent';
  static const String updateEvent = 'upcomingEvent/updateEvent';
  static const String deleteEvent = 'upcomingEvent/deleteEvent';

  static const String markAttendence = 'attendance/markAttendance';

  static const String getAllSubject = "classSubject/class-subjects/";
  static const String getAllExamsTypes = "examMaster/getAllExam";
  static const String createExam = 'api/exams/creatExamtime';

  static const String getTeacherLeave = 'leave/getLeaveByTeacherId';
  static const String submitTeacherLeave = 'leave/addLeave';
  static const String getLeaveTypes = 'leavemaster/getAllLeave';
  static const String getCompalainsByTeacherId =
      'complain/getComplainByTeacherId';

  /// teacher timetable
  static const String getTeacherTimetable = 'classtimetable/teacher';

  /// Report Card endpoints
  static const String getExistingMarks = 'examMarks/getByExamAndStudent';
  static const String submitReportCard = 'examResult/save';

  /// Subject Report endpoints
  static const String saveSubjectMarks = 'examMarks/save';

  /// Student Fee Status
  static const String getStudentFeeStatus = 'feeMaster/StudentFeeStatus';
  /// class management
  static const String createClass = 'classmaster/createClass';
  static const String updateClass = 'classmaster/updateClass';
  static const String deleteClass = 'classmaster/deleteClass';

  /// section management
  static const String getAllSections = 'sectionmaster/getAllSection';
  static const String createSection = 'sectionmaster/createSection';
  static const String updateSection = 'sectionmaster/updateSection';
  static const String deleteSection = 'sectionmaster/deleteSection';

  /// period time management
  static const String getAllPeriods = 'periodmaster/getAllPeriod';
  static const String createPeriod = 'periodmaster/createPeriod';
  static const String updatePeriod = 'periodmaster/updatePeriod';
  static const String deletePeriod = 'periodmaster/deletePeriod';

  /// subject management
  static const String getAllSubjects = 'subject/getAllSubject';
  static const String createSubject = 'subject/create';
  static const String updateSubject = 'subject/updateSubject';
  static const String deleteSubject = 'subject/deleteSubject';

  /// stream management
  static const String getAllStreams = 'streammaster/getAllStream';
  static const String createStream = 'streammaster/saveStream';
  static const String updateStream = 'streammaster/updateStream';
  static const String deleteStream = 'streammaster/deleteStream';

  /// fee management
  static const String getAllFees = 'feeMaster/getAllFee';
  static const String createFee = 'feeMaster/saveFee';
  static const String updateFee = 'feeMaster/updateFee';
  static const String deleteFee = 'feeMaster/deleteFee';

  /// transport management
  static const String saveTransport = 'transportMaster/saveTransport';
  static const String updateTransport = 'transportMaster/updateTransport';
  static const String deleteTransport = 'transportMaster/deleteTransport';

  /// class subject management
  static const String getAllClassSubjects = 'classSubject/getAllClassSubject';
  static const String saveClassSubject = 'classSubject/saveClassSubject';
  static const String updateClassSubject = 'classSubject/updateClassSubject';
  static const String deleteClassSubject = 'classSubject/deleteClassSubject';

  /// leave management
  static const String getAllLeaves = 'leavemaster/getAllLeave';
  static const String addLeave = 'leavemaster/addLeave';
  static const String updateLeave = 'leavemaster/updateLeave';
  static const String deleteLeave = 'leavemaster/deleteLeave';

  /// exam management
  static const String getAllExams = 'examMaster/getAllExam';
  static const String addExam = 'examMaster/addExam';
  static const String updateExam = 'examMaster/updateExam';
  static const String deleteExam = 'examMaster/deleteExam';

  /// timetable management
  static const String getSectionsByClassIdForTimetable = 'sectionmaster/getSectionByClassId';
  static const String getclassTimetableByClassSection = 'classtimetable/getByClassSection';
  static const String createTimetable = 'classtimetable/create';
  static const String updateTimetable = 'classtimetable/update';
}
