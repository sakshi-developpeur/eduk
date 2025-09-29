import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../data_modal/dashboard_models.dart';
import '../../../../data_modal/teacher_timetable_models.dart';
import '../../../class_teacher_screens/teacher_timeTable/services/teacher_timetable_service.dart';
import '../../widgets/stats_card.dart';
import 'package:intl/intl.dart';

class ClassTeacherDashboardContent extends StatefulWidget {
  final DashboardStatsModel? stats;
  final List<NoticeModel> notices;
  final List<EventModel> events;

  const ClassTeacherDashboardContent({
    super.key,
    this.stats,
    this.notices = const [],
    this.events = const [],
  });

  @override
  State<ClassTeacherDashboardContent> createState() =>
      _ClassTeacherDashboardContentState();
}

class _ClassTeacherDashboardContentState
    extends State<ClassTeacherDashboardContent> {
  final TeacherTimetableService _timetableService = TeacherTimetableService();
  List<TeacherTimetableEntry> todayClasses = [];
  bool isLoadingTimetable = false;
  String currentDay = '';
  String currentDate = '';

  @override
  void initState() {
    super.initState();
    _initializeCurrentDay();
    _loadTodayTimetable();
  }

  void _initializeCurrentDay() {
    final now = DateTime.now();
    currentDay = DateFormat('EEEE').format(now);
    currentDate = DateFormat('EEEE, MMMM d').format(now);
  }

  Future<void> _loadTodayTimetable() async {
    setState(() {
      isLoadingTimetable = true;
    });

    try {
      final timetableData = await _timetableService.getTeacherWeeklyTimetable();
      if (timetableData != null) {
        final todayEntries = await _timetableService.getTodaySchedule();
        setState(() {
          todayClasses = todayEntries;
        });
      }
    } catch (e) {
      print('Error loading today timetable: $e');
    } finally {
      setState(() {
        isLoadingTimetable = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(),

        Spacing.h(24),

        _buildStats(),

        Spacing.h(24),

        _buildTimeTableAndEvents(),
      ],
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(Icons.school_rounded, color: AppColor.primaryColor, size: 48.w),
          Spacing.h(16),
          Text(
            'Class Teacher Dashboard',
            style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
          ),
          Spacing.h(8),
          Text(
            'Manage your class — attendance, timetable and notices',
            style: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildStats() {
    final s =
        widget.stats ??
        DashboardStatsModel(
          totalClasses: 1,
          totalStudents: 30,
          totalEvents: widget.events.length,
          attendancePercentage: 92,
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Class Overview',
          style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
        ),
        Spacing.h(16),

        Row(
          children: [
            Expanded(
              child: StatsCard(
                title: 'Events',
                value: '${widget.events.length}',
                icon: Icons.event_rounded,
                color: AppColor.infoColor,
                subtitle: 'Upcoming',
              ),
            ),
            Spacing.w(16),
            Expanded(
              child: StatsCard(
                title: 'Notices',
                value: '${widget.notices.length}',
                icon: Icons.notifications_rounded,
                color: AppColor.warningColor,
                subtitle: 'Recent',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTimeTableAndEvents() {
    return LayoutBuilder(
      builder: (context, constraints) {
        // For narrow screens stack vertically (mobile), for wide show timetable + events side-by-side
        final isNarrow = constraints.maxWidth < 700;

        if (isNarrow) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [_buildTimeTable()],
          );
        }

        // wide layout: timetable expands, events/notices take fixed width and scroll if needed
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _buildTimeTable()),
            Spacing.w(16),
          ],
        );
      },
    );
  }

  Widget _buildTimeTable() {
    return Container(
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.schedule_rounded,
                color: AppColor.primaryColor,
                size: 20.w,
              ),
              Spacing.w(8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Today\'s Timetable ($currentDay)',
                    style: MyTextTheme.largeBCB.copyWith(
                      color: AppColor.textPrimary,
                    ),
                  ),
                  Text(
                    currentDate,
                    style: MyTextTheme.mediumBCN.copyWith(
                      color: AppColor.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),

          Spacing.h(16),

          if (isLoadingTimetable)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: CircularProgressIndicator(color: AppColor.primaryColor),
              ),
            )
          else if (todayClasses.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Icon(
                      Icons.free_breakfast_rounded,
                      color: AppColor.textSecondary,
                      size: 48.w,
                    ),
                    Spacing.h(12),
                    Text(
                      'No classes today',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.textSecondary,
                      ),
                    ),
                    Text(
                      'Enjoy your free time!',
                      style: MyTextTheme.smallBCN.copyWith(
                        color: AppColor.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: todayClasses.length,
              separatorBuilder: (_, __) => Spacing.h(12),
              itemBuilder: (context, index) {
                final entry = todayClasses[index];
                final timeRange = entry.timeRange;
                final periodName = entry.periodName ?? 'Period ${index + 1}';
                final className = '${entry.className} - ${entry.sectionName}';

                return _buildTimeTableRow(
                  timeRange,
                  entry.subjectName,
                  className,
                  periodName,
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildTimeTableRow(
    String time,
    String subject,
    String cls, [
    String? periodName,
  ]) {
    return Container(
      padding: AppPaddings.symmetric(h: 12, v: 12),
      decoration: BoxDecoration(
        color: AppColor.backgroundColor,
        borderRadius: AppRadius.all(8),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                time,
                style: MyTextTheme.mediumBCB.copyWith(
                  color: AppColor.textPrimary,
                ),
              ),
              Spacing.h(6),
              Text(
                periodName ?? '1st',
                style: MyTextTheme.smallBCN.copyWith(
                  color: AppColor.textSecondary,
                ),
              ),
            ],
          ),
          Spacing.w(16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  subject,
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.textPrimary,
                  ),
                ),
                Spacing.h(6),
                Text(
                  'Class: $cls',
                  style: MyTextTheme.smallBCN.copyWith(
                    color: AppColor.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.menu_book_rounded,
            color: AppColor.primaryColor,
            size: 20.w,
          ),
        ],
      ),
    );
  }
}
