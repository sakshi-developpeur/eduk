import 'package:get/get.dart';
import 'package:venture_edu_pro/bindings/create_exam_timetable_binding/create_exam_timetable_binding.dart';
import 'package:venture_edu_pro/bindings/dashboard_binding/dashboard_binding.dart';
import 'package:venture_edu_pro/bindings/fee_status_binding/fee_status_binding.dart';
import 'package:venture_edu_pro/bindings/hr_event_binding/event_binding.dart';
import 'package:venture_edu_pro/bindings/login_binding/login_binding.dart';
import 'package:venture_edu_pro/bindings/notice_binding/notice_binding.dart';
import 'package:venture_edu_pro/bindings/register_binding/register_binding.dart';
import 'package:venture_edu_pro/bindings/splash_binding/splash_binding.dart';
import 'package:venture_edu_pro/bindings/student_complain_binding/get_student_complain_binding.dart';
import 'package:venture_edu_pro/bindings/student_complain_binding/submit_complain_binding.dart';
import 'package:venture_edu_pro/bindings/teacher_attendance_binding_hr_role/teacher_attendance_binding_hr.dart';
import 'package:venture_edu_pro/bindings/teacher_leave_binding/submit_teacher_leave_binding.dart';
import 'package:venture_edu_pro/bindings/teacher_leave_binding/teacher_leave_binding.dart';
import 'package:venture_edu_pro/bindings/teacher_timetable_binding/teacher_timetable_binding.dart';
import 'package:venture_edu_pro/data_modal/student_fee_models.dart';
import 'package:venture_edu_pro/screens/Student/student_fee_status/views/fee_status_view.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/all_complain/submit_complain/view/add_complain_view.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/all_complain/view/all_complain_view.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/create_exam_timetable/views/create_exam_timetable_view.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/teacher_leave/add_teacher_leave/view/add_teacher_leave_view.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/teacher_leave/view/teacher_leave_view.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/teacher_timeTable/views/teacher_timetable_view.dart';
import 'package:venture_edu_pro/screens/dashboard/dashboard_view.dart';
import 'package:venture_edu_pro/screens/hr_screens/events/views/events_view.dart';
import 'package:venture_edu_pro/screens/login/login_view.dart';
import 'package:venture_edu_pro/screens/hr_screens/notice/views/notice_view.dart'
    as hr_notice;
import 'package:venture_edu_pro/screens/hr_screens/notice/add_notice/views/add_notice_view.dart';
import 'package:venture_edu_pro/bindings/notice_binding/add_notice_binding.dart';
import 'package:venture_edu_pro/screens/hr_screens/teacher_feedback/views/teacher_feedback_view.dart';
import 'package:venture_edu_pro/bindings/teacher_feedback_binding/teacher_feedback_binding.dart';
import 'package:venture_edu_pro/screens/hr_screens/mark_teacher_attendence/views/teacher_attendance_view.dart';
import 'package:venture_edu_pro/bindings/teacher_attendance_binding/teacher_attendance_binding.dart';
import 'package:venture_edu_pro/screens/hr_screens/vendors/views/vendor_view.dart';
import 'package:venture_edu_pro/screens/hr_screens/vendors/add_vendor/views/add_vendor_view.dart';
import 'package:venture_edu_pro/screens/hr_screens/vendors/add_vendor/views/vendor_document_upload_view.dart';
import 'package:venture_edu_pro/bindings/vendor_binding/vendor_binding.dart';
import 'package:venture_edu_pro/bindings/vendor_binding/vendor_document_binding.dart';
import 'package:venture_edu_pro/screens/register/register_view.dart';
import 'package:venture_edu_pro/screens/splash_screen/splash_view.dart';
import 'package:venture_edu_pro/screens/Student/student_time_table/views/timetable_view.dart';
import 'package:venture_edu_pro/bindings/time_table_binding/timetable_binding.dart';
import 'package:venture_edu_pro/screens/Student/student_profile/views/profile_view.dart';
import 'package:venture_edu_pro/bindings/profile_binding/profile_binding.dart';
import 'package:venture_edu_pro/screens/Student/transport/views/transport_view.dart';
import 'package:venture_edu_pro/bindings/transport_binding/transport_binding.dart';
import 'package:venture_edu_pro/screens/Student/student_attendance/views/attendance_view.dart';
import 'package:venture_edu_pro/bindings/attendance_binding/attendance_binding.dart';
import 'package:venture_edu_pro/screens/Student/student_exam_result/views/exam_result_view.dart';
import 'package:venture_edu_pro/bindings/exam_result_binding/exam_result_binding.dart';
import 'package:venture_edu_pro/screens/Student/student_home_work/views/homework_view.dart';
import 'package:venture_edu_pro/bindings/student_home_work_binding/homework_binding.dart';
import 'package:venture_edu_pro/screens/Student/exam_date_sheet/views/exam_date_sheet_view.dart';
import 'package:venture_edu_pro/bindings/exam_date_sheet_binding/exam_date_sheet_binding.dart';
import 'package:venture_edu_pro/screens/Accounts/student_registration/views/student_registration_view.dart';
import 'package:venture_edu_pro/bindings/student_registration_binding/student_registration_binding.dart';
import 'package:venture_edu_pro/screens/Accounts/teacher_salary/views/teacher_salary_view.dart';
import 'package:venture_edu_pro/bindings/teacher_salary_binding/teacher_salary_binding.dart';
import 'package:venture_edu_pro/screens/Accounts/student_record/views/student_record_view.dart';
import 'package:venture_edu_pro/bindings/student_record_binding/student_record_binding.dart';
import 'package:venture_edu_pro/screens/Accounts/expenses/views/expense_view.dart';
import 'package:venture_edu_pro/bindings/expenses_binding/expense_binding.dart';
import 'package:venture_edu_pro/screens/hr_screens/leave_manager/views/leave_manager_view.dart';
import 'package:venture_edu_pro/bindings/leave_manager_binding/leave_manager_binding.dart';
import 'package:venture_edu_pro/screens/hr_screens/staff/all_teachers/views/all_teachers_view.dart';
import 'package:venture_edu_pro/bindings/staff_binding/all_teachers_binding.dart';
import 'package:venture_edu_pro/screens/hr_screens/staff/teacher_registration/views/teacher_registration_view.dart';
import 'package:venture_edu_pro/bindings/staff_binding/teacher_registration_binding.dart';
import 'package:venture_edu_pro/screens/hr_screens/staff/teacher_details/views/teacher_details_view.dart';
import 'package:venture_edu_pro/bindings/staff_binding/teacher_details_binding.dart';
import 'package:venture_edu_pro/screens/hr_screens/staff/teacher_document_upload/views/teacher_document_upload_view.dart';
import 'package:venture_edu_pro/bindings/staff_binding/teacher_document_binding.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/teacher_profile/views/teacher_profile_view.dart';
import 'package:venture_edu_pro/bindings/teacher_profile_binding/teacher_profile_binding.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/students_list/views/students_list_view.dart';
import 'package:venture_edu_pro/bindings/students_list_binding/students_list_binding.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/assignment/views/assignment_view.dart';
import 'package:venture_edu_pro/bindings/assignment_binding/assignment_binding.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/assignment/views/assignment_list_view.dart';
import 'package:venture_edu_pro/core/middleware/role_middleware.dart';
import 'app_routes.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/teacher_attendence/views/teacher_attendance_view.dart'
    as class_teacher_view;
import 'package:venture_edu_pro/bindings/teacher_attendance_binding/teacher_attendance_binding.dart'
    as ClassTeacherBinding;
import 'package:venture_edu_pro/screens/class_teacher_screens/report_card/report_card_page.dart';
import 'package:venture_edu_pro/bindings/report_card_binding/report_card_binding.dart';
import 'package:venture_edu_pro/screens/class_teacher_screens/subject_report/subject_report_page.dart';
import 'package:venture_edu_pro/bindings/subject_report_binding/subject_report_binding.dart';
import 'package:venture_edu_pro/core/middleware/role_middleware.dart';
import 'app_routes.dart';
import 'package:venture_edu_pro/bindings/admin_binding/admin_notice_approval_binding.dart';
import 'package:venture_edu_pro/bindings/admin_binding/admin_teacher_feedback_binding.dart';
import 'package:venture_edu_pro/bindings/admin_binding/admin_ct_approval_binding.dart';
import 'package:venture_edu_pro/bindings/admin_binding/admin_teacher_attendance_binding.dart';
import 'package:venture_edu_pro/screens/admin/notice_approval/admin_notice_approval_view.dart';
import 'package:venture_edu_pro/screens/admin/teacher_feedback/admin_teacher_feedback_view.dart';
import 'package:venture_edu_pro/screens/admin/ct_approval/admin_ct_approval_view.dart';
import 'package:venture_edu_pro/screens/admin/teacher_attendance/admin_teacher_attendance_view.dart';
import 'package:venture_edu_pro/screens/dashboard/role_specific/management/management_dashboard_view.dart';
import 'package:venture_edu_pro/bindings/management_binding/management_dashboard_binding.dart';
import 'package:venture_edu_pro/screens/management/class_management/views/class_management_view.dart';
import 'package:venture_edu_pro/bindings/management_binding/class_management_binding.dart';
import 'package:venture_edu_pro/screens/management/section_management/views/section_management_view.dart';
import 'package:venture_edu_pro/bindings/management_binding/section_management_binding.dart';
import 'package:venture_edu_pro/screens/management/period_time_management/views/period_time_management_view.dart';
import 'package:venture_edu_pro/bindings/management_binding/period_time_management_binding.dart';
import 'package:venture_edu_pro/screens/management/subject_management/views/subject_management_view.dart';
import 'package:venture_edu_pro/bindings/management_binding/subject_management_binding.dart';
import 'package:venture_edu_pro/screens/management/stream_management/views/stream_management_view.dart';
import 'package:venture_edu_pro/bindings/management_binding/stream_management_binding.dart';
import 'package:venture_edu_pro/screens/management/fee_management/views/fee_management_view.dart';
import 'package:venture_edu_pro/bindings/management_binding/fee_management_binding.dart';
import 'package:venture_edu_pro/screens/management/transport_management/views/transport_management_view.dart';
import 'package:venture_edu_pro/bindings/management_binding/transport_management_binding.dart';
import 'package:venture_edu_pro/screens/management/class_subject_management/views/class_subject_management_view.dart';
import 'package:venture_edu_pro/bindings/management_binding/class_subject_management_binding.dart';
import 'package:venture_edu_pro/screens/management/leave_management/views/leave_management_view.dart';
import 'package:venture_edu_pro/bindings/management_binding/leave_management_binding.dart';
import 'package:venture_edu_pro/screens/management/exam_management/views/exam_management_view.dart';
import 'package:venture_edu_pro/bindings/management_binding/exam_management_binding.dart';
import 'package:venture_edu_pro/screens/management/timetable_management/views/timetable_management_view.dart';
import 'package:venture_edu_pro/bindings/management_binding/timetable_management_binding.dart';

class PageRoutes {
  static const INITIAL = AppRoutes.root;
  static const leftToRight = Transition.leftToRight;
  static final routes = [
    GetPage(
      name: AppRoutes.root,
      page: () => const SplashView(),
      transition: leftToRight,
      binding: SplashBinding(),
    ),
    // Admin specific pages
    GetPage(
      name: AppRoutes.noticeApproval,
      page: () => const AdminNoticeApprovalView(),
      transition: leftToRight,
      binding: AdminNoticeApprovalBinding(),
      middlewares: [AdminAndManagementRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.teacherFeedbackAdmin,
      page: () => const AdminTeacherFeedbackView(),
      transition: leftToRight,
      binding: AdminTeacherFeedbackBinding(),
      middlewares: [AdminAndManagementRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.ctApproval,
      page: () => const AdminCTApprovalView(),
      transition: leftToRight,
      binding: AdminCTApprovalBinding(),
      middlewares: [AdminAndManagementRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.adminTeacherAttendance,
      page: () => const AdminTeacherAttendanceView(),
      transition: leftToRight,
      binding: AdminTeacherAttendanceBinding(),
      middlewares: [AdminAndManagementRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      transition: leftToRight,
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.signUp,
      page: () => const RegisterView(),
      transition: leftToRight,
      binding: RegisterBinding(),
    ),
    GetPage(
      name: AppRoutes.dashboard,
      page: () => const DashboardView(),
      transition: leftToRight,
      binding: DashboardBinding(),
    ),
    // Role-based dashboard routes
    GetPage(
      name: AppRoutes.studentDashboard,
      page: () => const DashboardView(),
      transition: leftToRight,
      binding: DashboardBinding(),
      middlewares: [StudentRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.teacherDashboard,
      page: () => const DashboardView(),
      transition: leftToRight,
      binding: DashboardBinding(),
      middlewares: [TeacherRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.adminDashboard,
      page: () => const DashboardView(),
      transition: leftToRight,
      binding: DashboardBinding(),
      middlewares: [AdminRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.accountDashboard,
      page: () => const DashboardView(),
      transition: leftToRight,
      binding: DashboardBinding(),
      middlewares: [AccountRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.hrDashboard,
      page: () => const DashboardView(),
      transition: leftToRight,
      binding: DashboardBinding(),
      middlewares: [HRRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.managementDashboard,
      page: () => const ManagementDashboardView(),
      transition: leftToRight,
      binding: ManagementDashboardBinding(),
      middlewares: [AdminAndManagementRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.classManagement,
      page: () => const ClassManagementView(),
      transition: leftToRight,
      binding: ClassManagementBinding(),
      middlewares: [AdminAndManagementRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.sectionManagement,
      page: () => const SectionManagementView(),
      transition: leftToRight,
      binding: SectionManagementBinding(),
      middlewares: [AdminAndManagementRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.periodTimeManagement,
      page: () => const PeriodTimeManagementView(),
      transition: leftToRight,
      binding: PeriodTimeManagementBinding(),
      middlewares: [AdminAndManagementRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.subjectManagement,
      page: () => const SubjectManagementView(),
      transition: leftToRight,
      binding: SubjectManagementBinding(),
      middlewares: [AdminAndManagementRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.streamManagement,
      page: () => const StreamManagementView(),
      transition: leftToRight,
      binding: StreamManagementBinding(),
      middlewares: [AdminAndManagementRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.feeManagement,
      page: () => const FeeManagementView(),
      transition: leftToRight,
      binding: FeeManagementBinding(),
      middlewares: [AdminAndManagementRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.transportManagement,
      page: () => const TransportManagementView(),
      transition: leftToRight,
      binding: TransportManagementBinding(),
      middlewares: [AdminAndManagementRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.classSubjectManagement,
      page: () => const ClassSubjectManagementView(),
      transition: leftToRight,
      binding: ClassSubjectManagementBinding(),
      middlewares: [AdminAndManagementRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.leaveManagement,
      page: () => const LeaveManagementView(),
      transition: leftToRight,
      binding: LeaveManagementBinding(),
      middlewares: [AdminAndManagementRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.examManagement,
      page: () => const ExamManagementView(),
      transition: leftToRight,
      binding: ExamManagementBinding(),
      middlewares: [AdminAndManagementRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.timeTableManagement,
      page: () => const TimetableManagementView(),
      transition: leftToRight,
      binding: TimetableManagementBinding(),
      middlewares: [AdminAndManagementRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.classTeacherDashboard,
      page: () => const DashboardView(),
      transition: leftToRight,
      binding: DashboardBinding(),
      middlewares: [ClassTeacherRoleMiddleware()],
    ),
    // Student routes
    GetPage(
      name: AppRoutes.studentTimetable,
      page: () => const TimetableView(),
      transition: leftToRight,
      binding: TimetableBinding(),
      middlewares: [StudentRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.studentProfile,
      page: () => const ProfileView(),
      transition: leftToRight,
      binding: ProfileBinding(),
      middlewares: [StudentRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.studentFeeStatus,
      page: () => const FeeStatusView(),
      transition: leftToRight,
      binding: FeeStatusBinding(),
      middlewares: [StudentRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.studentTransport,
      page: () => const TransportView(),
      transition: leftToRight,
      binding: TransportBinding(),
      middlewares: [StudentRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.studentAttendance,
      page: () => const AttendanceView(),
      transition: leftToRight,
      binding: AttendanceBinding(),
      middlewares: [StudentRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.studentExamResult,
      page: () => const ExamResultView(),
      transition: leftToRight,
      binding: ExamResultBinding(),
      middlewares: [StudentRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.studentHomework,
      page: () => const HomeworkView(),
      transition: leftToRight,
      binding: HomeworkBinding(),
      middlewares: [StudentRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.studentExamDateSheet,
      page: () => const ExamDateSheetView(),
      transition: leftToRight,
      binding: ExamDateSheetBinding(),
      middlewares: [StudentRoleMiddleware()],
    ),
    // Account routes
    GetPage(
      name: AppRoutes.studentRegistration,
      page: () => const StudentRegistrationView(),
      transition: leftToRight,
      binding: StudentRegistrationBinding(),
      middlewares: [AccountRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.teacherSalary,
      page: () => const TeacherSalaryView(),
      transition: leftToRight,
      binding: TeacherSalaryBinding(),
      middlewares: [AccountRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.studentRecord,
      page: () => const StudentRecordView(),
      transition: leftToRight,
      binding: StudentRecordBinding(),
      middlewares: [AccountRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.expenses,
      page: () => const ExpenseView(),
      transition: leftToRight,
      binding: ExpenseBinding(),
      middlewares: [AccountRoleMiddleware()],
    ),
    // HR routes
    GetPage(
      name: AppRoutes.leaveManager,
      page: () => const LeaveManagerView(),
      transition: leftToRight,
      binding: LeaveManagerBinding(),
      middlewares: [HRRoleMiddleware()],
    ),

    GetPage(
      name: AppRoutes.notice,
      page: () => const hr_notice.NoticeView(),
      transition: leftToRight,
      binding: NoticeBinding(),
      // middlewares: [HRRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.addNotice,
      page: () => const AddNoticeView(),
      transition: leftToRight,
      binding: AddNoticeBinding(),
      middlewares: [HRRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.events,
      page: () => const EventsView(),
      transition: leftToRight,
      binding: EventBinding(),
      // middlewares: [HRRoleMiddleware()],
    ),

    // Staff Management routes
    GetPage(
      name: AppRoutes.allTeachers,
      page: () => const AllTeachersView(),
      transition: leftToRight,
      binding: AllTeachersBinding(),
      middlewares: [HRRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.teacherRegistration,
      page: () => const TeacherRegistrationView(),
      transition: leftToRight,
      binding: TeacherRegistrationBinding(),
      middlewares: [HRRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.teacherDetails,
      page: () => const TeacherDetailsView(),
      transition: leftToRight,
      binding: TeacherDetailsBinding(),
      middlewares: [HRRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.teacherDocumentUpload,
      page: () => const TeacherDocumentUploadView(),
      transition: leftToRight,
      binding: TeacherDocumentBinding(),
      middlewares: [HRRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.teacherProfile,
      page: () => const TeacherProfileView(),
      transition: leftToRight,
      binding: TeacherProfileBinding(),
      // middlewares: [ClassTeacherRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.studentsList,
      page: () => const StudentsListView(),
      transition: leftToRight,
      binding: StudentsListBinding(),
      middlewares: [ClassTeacherRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.addAssignment,
      page: () => const AssignmentView(),
      transition: leftToRight,
      binding: AssignmentBinding(),
      // middlewares: [ClassTeacherRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.assignments,
      page: () => const AssignmentListView(),
      transition: leftToRight,
      binding: AssignmentBinding(),
      // middlewares: [ClassTeacherRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.teacherFeedback,
      page: () => const TeacherFeedbackView(),
      transition: leftToRight,
      binding: TeacherFeedbackBinding(),
      middlewares: [HRRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.markTeacherAttendance,
      page: () => const TeacherAttendanceView(),
      transition: leftToRight,
      binding: HrTeacherAttendanceBinding(),
      middlewares: [HRRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.classTeacherAttendance,
      page: () => const class_teacher_view.TeacherAttendanceView(),
      transition: leftToRight,
      binding: ClassTeacherBinding.TeacherAttendanceBinding(),
      middlewares: [ClassTeacherRoleMiddleware()],
    ),
    // Vendor Management routes
    GetPage(
      name: AppRoutes.vendors,
      page: () => const VendorView(),
      transition: leftToRight,
      binding: VendorBinding(),
      middlewares: [HRRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.addVendor,
      page: () => const AddVendorView(),
      transition: leftToRight,
      binding: VendorBinding(),
      middlewares: [HRRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.vendorDocumentUpload,
      page: () => const VendorDocumentUploadView(),
      transition: leftToRight,
      binding: VendorDocumentBinding(),
      middlewares: [HRRoleMiddleware()],
    ),

    GetPage(
      name: AppRoutes.teacherLeave,
      page: () => const TeacherLeaveView(),
      transition: leftToRight,
      binding: TeacherLeaveBinding(),
      // middlewares: [ClassTeacherRoleMiddleware()],
    ),

    GetPage(
      name: AppRoutes.addTeacherLeave,
      page: () => const AddTeacherLeaveView(),
      transition: leftToRight,
      binding: SubmitTeacherLeaveBinding(),
      // middlewares: [ClassTeacherRoleMiddleware()],
    ),

    GetPage(
      name: AppRoutes.studentComplain,
      page: () => const AllComplainView(),
      transition: leftToRight,
      binding: GetStudentComplainBinding(),
      // middlewares: [ClassTeacherRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.submitStudentComplain,
      page: () => const AddComplainView(),
      transition: leftToRight,
      binding: SubmitComplainBinding(),
      // middlewares: [ClassTeacherRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.teacherTimeTable,
      page: () => const TeacherTimetableView(),
      transition: leftToRight,
      binding: TeacherTimetableBinding(),
      // middlewares: [ClassTeacherRoleMiddleware()],
    ),

    // Report Card route
    GetPage(
      name: AppRoutes.reportCard,
      page: () => const ReportCardPage(),
      transition: leftToRight,
      binding: ReportCardBinding(),
      middlewares: [ClassTeacherRoleMiddleware()],
    ),

    // Subject Report route
    GetPage(
      name: AppRoutes.subjectReport,
      page: () => const SubjectReportPage(),
      transition: leftToRight,
      binding: SubjectReportBinding(),
      middlewares: [ClassTeacherRoleMiddleware()],
    ),

    GetPage(
      name: AppRoutes.createExamTimetable,
      page: () => const CreateExamTimetableView(),
      transition: leftToRight,
      binding: CreateExamTimetableBinding(),
      middlewares: [ClassTeacherRoleMiddleware()],
    ),
  ];
}
