import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/data_modal/dashboard_models.dart';
import '../../dashboard_service.dart';

class ManagementDashboardController extends BaseController {
  final DashboardService _dashboardService = DashboardService();

  // Scaffold key for drawer control
  late final GlobalKey<ScaffoldState> scaffoldKey;

  // Dashboard data
  final Rx<DashboardStatsModel?> dashboardStats = Rx<DashboardStatsModel?>(null);
  final RxList<NoticeModel> notices = <NoticeModel>[].obs;
  final RxList<EventModel> events = <EventModel>[].obs;
  final RxList<ComplaintModel> complaints = <ComplaintModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    scaffoldKey = GlobalKey<ScaffoldState>();
    loadDashboardData();
  }

  /// Load all dashboard data
  Future<void> loadDashboardData() async {
    try {
      setLoadingState(true);
      await Future.wait([
        loadDashboardStats(),
        loadNotices(),
        loadEvents(),
      ]);
    } catch (e) {
      showErrorMessage(message: 'Failed to load dashboard data: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Load dashboard statistics
  Future<void> loadDashboardStats() async {
    try {
      final studentsCount = await _dashboardService.getAllStudentsCount();
      final teachersCount = await _dashboardService.getAllTeachersCount();
      final classesCount = await _dashboardService.getAllClassesCount();
      final vendorsCount = await _dashboardService.getAllVendorsCount();
      
      dashboardStats.value = DashboardStatsModel(
        totalStudents: studentsCount,
        totalTeachers: teachersCount,
        totalClasses: classesCount,
        totalVendors: vendorsCount,
      );
    } catch (e) {
      print('Error loading dashboard stats: $e');
    }
  }

  /// Load latest notices
  Future<void> loadNotices() async {
    try {
      final noticesList = await _dashboardService.getAllNotices();
      notices.assignAll(noticesList);
    } catch (e) {
      print('Error loading notices: $e');
    }
  }

  /// Load upcoming events
  Future<void> loadEvents() async {
    try {
      final eventsList = await _dashboardService.getAllEvents();
      events.assignAll(eventsList);
    } catch (e) {
      print('Error loading events: $e');
    }
  }

  /// Refresh dashboard data
  Future<void> refreshDashboard() async {
    await loadDashboardData();
  }

  /// Get current date in formatted string
  String getCurrentDate() {
    final now = DateTime.now();
    final months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    final weekdays = [
      'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'
    ];
    return '${weekdays[now.weekday - 1]}, ${months[now.month - 1]} ${now.day}, ${now.year}';
  }

  /// Get current time in formatted string
  String getCurrentTime() {
    final now = DateTime.now();
    return '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
  }
}
