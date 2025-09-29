class AppRoutes {
  static const String root = '/root';
  static const String login = '/login';
  static const String signUp = '/signUp';
  static const String dashboard = '/dashboard';

  // Role-based dashboard routes
  static const String studentDashboard = '/student-dashboard';
  static const String teacherDashboard = '/teacher-dashboard';
  static const String adminDashboard = '/admin-dashboard';
  static const String accountDashboard = '/account-dashboard';
  static const String hrDashboard = '/hr-dashboard';
  static const String managementDashboard = '/management-dashboard';
  static const String classTeacherDashboard = '/class-teacher-dashboard';

  // Student routes
  static const String studentTimetable = '/student-timetable';
  static const String studentProfile = '/student-profile';
  static const String studentTransport = '/student-transport';
  static const String studentAttendance = '/student-attendance';
  static const String studentExamResult = '/student-exam-result';
  static const String studentHomework = '/student-homework';
  static const String studentExamDateSheet = '/student-exam-datesheet';
  static const String studentFeeStatus = '/student-fee-status';

  // Account routes
  static const String studentRegistration = '/student-registration';
  static const String teacherSalary = '/teacher-salary';
  static const String studentRecord = '/student-record';
  static const String expenses = '/expenses';

  // HR routes
  static const String leaveManager = '/leave-manager';
  static const String allTeachers = '/all-teachers';
  static const String teacherRegistration = '/teacher-registration';
  static const String teacherDetails = '/teacher-details';
  static const String teacherDocumentUpload = '/teacher-document-upload';
  static const String teacherFeedback = '/teacher-feedback';
  static const String markTeacherAttendance = '/mark-teacher-attendance';

  // Class teacher attendance route
  static const String classTeacherAttendance = '/class-teacher-attendance';

  // Class teacher profile
  static const String teacherProfile = '/teacher-profile';

  // Class teacher students list
  static const String studentsList = '/students-list';

  // Class teacher assignment
  static const String addAssignment = '/assignment';
  static const String assignments = '/assignments';
  static const String createExamTimetable = '/create-exam-timetable';

  static const String teacherTimeTable = '/teacher-timeTable';

  // Notice routes
  static const String notice = '/notice';
  static const String addNotice = '/add-notice';
  static const String events = '/events';
  static const String noticeApproval = '/admin-notice-approval';
  static const String teacherFeedbackAdmin = '/admin-teacher-feedback';
  static const String ctApproval = '/admin-ct-approval';
  static const String adminTeacherAttendance = '/admin-teacher-attendance';

  // Management routes
  static const String classManagement = '/class-management';
  static const String sectionManagement = '/section-management';
  static const String periodTimeManagement = '/period-time-management';
  static const String subjectManagement = '/subject-management';
  static const String streamManagement = '/stream-management';
  static const String feeManagement = '/fee-management';
  static const String transportManagement = '/transport-management';
  static const String classSubjectManagement = '/class-subject-management';
  static const String leaveManagement = '/leave-management';
  static const String examManagement = '/exam-management';
  static const String timeTableManagement = '/time-table-management';

  // Vendor Management
  static const String vendors = '/vendors';
  static const String addVendor = '/add-vendor';
  static const String vendorDocumentUpload = '/vendor-document-upload';

  // teacher leave management
  static const String teacherLeave = '/teacher-leave';
  static const String addTeacherLeave = '/add-teacher-leave';
  static const String studentComplain = '/all-complain';
  static const String submitStudentComplain = '/submit-complain';

  // Report Card
  static const String reportCard = '/report-card';

  // Subject Report
  static const String subjectReport = '/subject-report';
}
