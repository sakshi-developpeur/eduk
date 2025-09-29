import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../data_modal/exam_timetable_models.dart';

class SubjectExamRow extends StatefulWidget {
  final ExamSubjectRow subject;
  final int index;
  final Function(int, String) onDateChanged;
  final Function(int, String) onStartTimeChanged;
  final Function(int, String) onEndTimeChanged;
  final Function(int, String) onDurationChanged;
  final String suggestedDuration;

  const SubjectExamRow({
    super.key,
    required this.subject,
    required this.index,
    required this.onDateChanged,
    required this.onStartTimeChanged,
    required this.onEndTimeChanged,
    required this.onDurationChanged,
    required this.suggestedDuration,
  });

  @override
  State<SubjectExamRow> createState() => _SubjectExamRowState();
}

class _SubjectExamRowState extends State<SubjectExamRow> {
  late TextEditingController _durationController;

  @override
  void initState() {
    super.initState();
    _durationController = TextEditingController();

    // Schedule duration calculation after the current build frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateDuration();
    });
  }

  void _updateDuration() {
    final startTime = widget.subject.startTime;
    final endTime = widget.subject.endTime;

    if (startTime.isNotEmpty && endTime.isNotEmpty) {
      final duration = _calculateDuration(startTime, endTime);

      // Only update if the duration has actually changed
      if (_durationController.text != duration) {
        _durationController.text = duration;

        // Schedule the callback to avoid setState during build
        if (mounted) {
          Future.microtask(() {
            if (mounted) {
              widget.onDurationChanged(widget.index, duration);
            }
          });
        }
      }
    } else {
      if (_durationController.text.isNotEmpty) {
        _durationController.text = '';

        if (mounted) {
          Future.microtask(() {
            if (mounted) {
              widget.onDurationChanged(widget.index, '');
            }
          });
        }
      }
    }
  }

  String _calculateDuration(String startTime, String endTime) {
    try {
      // Parse time strings (assuming format like "9:00 AM" or "21:00")
      final start = _parseTimeString(startTime);
      final end = _parseTimeString(endTime);

      if (start == null || end == null) return '';

      // Calculate difference
      Duration difference = end.difference(start);

      // Handle case where end time is next day
      if (difference.isNegative) {
        difference = end.add(const Duration(days: 1)).difference(start);
      }

      final hours = difference.inHours;
      final minutes = difference.inMinutes % 60;

      if (hours == 0 && minutes == 0) {
        return '';
      } else if (hours == 0) {
        return '$minutes minutes';
      } else if (minutes == 0) {
        return '$hours ${hours == 1 ? 'hour' : 'hours'}';
      } else {
        return '$hours ${hours == 1 ? 'hour' : 'hours'} $minutes minutes';
      }
    } catch (e) {
      return '';
    }
  }

  DateTime? _parseTimeString(String timeStr) {
    try {
      // Handle different time formats
      final now = DateTime.now();

      // Try parsing 12-hour format (e.g., "9:00 AM", "2:30 PM")
      if (timeStr.contains('AM') || timeStr.contains('PM')) {
        final parts = timeStr.split(' ');
        if (parts.length != 2) return null;

        final timePart = parts[0];
        final period = parts[1].toUpperCase();

        final timeParts = timePart.split(':');
        if (timeParts.length != 2) return null;

        int hour = int.parse(timeParts[0]);
        final minute = int.parse(timeParts[1]);

        // Convert to 24-hour format
        if (period == 'PM' && hour != 12) {
          hour += 12;
        } else if (period == 'AM' && hour == 12) {
          hour = 0;
        }

        return DateTime(now.year, now.month, now.day, hour, minute);
      }

      // Try parsing 24-hour format (e.g., "09:00", "14:30")
      final timeParts = timeStr.split(':');
      if (timeParts.length == 2) {
        final hour = int.parse(timeParts[0]);
        final minute = int.parse(timeParts[1]);
        return DateTime(now.year, now.month, now.day, hour, minute);
      }

      return null;
    } catch (e) {
      return null;
    }
  }

  @override
  void didUpdateWidget(SubjectExamRow oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Update duration when widget is rebuilt with new data
    if (oldWidget.subject.startTime != widget.subject.startTime ||
        oldWidget.subject.endTime != widget.subject.endTime) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _updateDuration();
      });
    }
  }

  @override
  void dispose() {
    _durationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12),
        border: Border.all(
          color: widget.subject.isComplete
              ? AppColor.successColor.withOpacity(0.3)
              : AppColor.borderColor,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Mobile layout for smaller screens
          if (constraints.maxWidth < 600) {
            return _buildMobileLayout();
          }
          // Desktop/tablet layout for larger screens
          return _buildDesktopLayout();
        },
      ),
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Subject Header with completion status
        Row(
          children: [
            Expanded(
              child: Text(
                widget.subject.subjectName,
                style: MyTextTheme.mediumBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontSize: 16.sp,
                ),
              ),
            ),
            if (widget.subject.isComplete)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.check_circle_rounded,
                    color: AppColor.successColor,
                    size: 16.w,
                  ),
                  Spacing.w(4),
                  Text(
                    'Complete',
                    style: MyTextTheme.smallBCN.copyWith(
                      color: AppColor.successColor,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
          ],
        ),

        Spacing.h(16),

        // Date field - full width
        _buildMobileDateField(),

        Spacing.h(12),

        // Time fields in a row
        Row(
          children: [
            Expanded(
              child: _buildMobileTimeField(
                label: 'Start Time',
                value: widget.subject.startTime,
                onChanged: (time) =>
                    widget.onStartTimeChanged(widget.index, time),
              ),
            ),
            Spacing.w(12),
            Expanded(
              child: _buildMobileTimeField(
                label: 'End Time',
                value: widget.subject.endTime,
                onChanged: (time) =>
                    widget.onEndTimeChanged(widget.index, time),
              ),
            ),
          ],
        ),

        Spacing.h(12),

        // Duration field - full width
        _buildMobileDurationField(),
      ],
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      children: [
        // Subject Name
        SizedBox(
          width: 120.w,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.subject.subjectName,
                style: MyTextTheme.mediumBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontSize: 14.sp,
                ),
              ),
              if (widget.subject.isComplete)
                Row(
                  children: [
                    Icon(
                      Icons.check_circle_rounded,
                      color: AppColor.successColor,
                      size: 12.w,
                    ),
                    Spacing.w(4),
                    Text(
                      'Complete',
                      style: MyTextTheme.smallBCN.copyWith(
                        color: AppColor.successColor,
                        fontSize: 10.sp,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),

        Spacing.w(16),

        // Exam Date
        Expanded(flex: 2, child: _buildDateField()),

        Spacing.w(12),

        // Start Time
        Expanded(
          flex: 1,
          child: _buildTimeField(
            label: 'Start Time',
            value: widget.subject.startTime,
            onChanged: (time) => widget.onStartTimeChanged(widget.index, time),
          ),
        ),

        Spacing.w(12),

        // End Time
        Expanded(
          flex: 1,
          child: _buildTimeField(
            label: 'End Time',
            value: widget.subject.endTime,
            onChanged: (time) => widget.onEndTimeChanged(widget.index, time),
          ),
        ),

        Spacing.w(12),

        // Duration
        Expanded(flex: 1, child: _buildDurationField()),
      ],
    );
  }

  Widget _buildMobileDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Exam Date',
          style: MyTextTheme.mediumBCB.copyWith(
            color: AppColor.textSecondary,
            fontSize: 12.sp,
          ),
        ),
        Spacing.h(6),
        GestureDetector(
          onTap: () => _selectDate(),
          child: Container(
            width: double.infinity,
            padding: AppPaddings.symmetric(h: 12, v: 12),
            decoration: BoxDecoration(
              color: AppColor.backgroundColor,
              borderRadius: AppRadius.all(8),
              border: Border.all(
                color: widget.subject.isValidDate
                    ? AppColor.successColor.withOpacity(0.3)
                    : AppColor.borderColor,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.calendar_today_rounded,
                  color: widget.subject.examDate.isNotEmpty
                      ? AppColor.primaryColor
                      : AppColor.textSecondary,
                  size: 18.w,
                ),
                Spacing.w(10),
                Expanded(
                  child: Text(
                    widget.subject.examDate.isNotEmpty
                        ? _formatDate(widget.subject.examDate)
                        : 'Select exam date',
                    style: MyTextTheme.mediumBCN.copyWith(
                      color: widget.subject.examDate.isNotEmpty
                          ? AppColor.textPrimary
                          : AppColor.textSecondary,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileTimeField({
    required String label,
    required String value,
    required Function(String) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: MyTextTheme.mediumBCB.copyWith(
            color: AppColor.textSecondary,
            fontSize: 12.sp,
          ),
        ),
        Spacing.h(6),
        GestureDetector(
          onTap: () => _selectTime(onChanged),
          child: Container(
            width: double.infinity,
            padding: AppPaddings.symmetric(h: 12, v: 12),
            decoration: BoxDecoration(
              color: AppColor.backgroundColor,
              borderRadius: AppRadius.all(8),
              border: Border.all(color: AppColor.borderColor),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.access_time_rounded,
                  color: value.isNotEmpty
                      ? AppColor.primaryColor
                      : AppColor.textSecondary,
                  size: 18.w,
                ),
                Spacing.w(10),
                Expanded(
                  child: Text(
                    value.isNotEmpty ? value : 'Select time',
                    style: MyTextTheme.mediumBCN.copyWith(
                      color: value.isNotEmpty
                          ? AppColor.textPrimary
                          : AppColor.textSecondary,
                      fontSize: 14.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMobileDurationField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Duration',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.textSecondary,
                fontSize: 12.sp,
              ),
            ),
            Spacing.w(4),
            Icon(
              Icons.calculate_rounded,
              color: AppColor.textSecondary,
              size: 12.w,
            ),
            Spacing.w(2),
            Text(
              '(Auto)',
              style: MyTextTheme.smallBCN.copyWith(
                color: AppColor.textSecondary,
                fontSize: 10.sp,
              ),
            ),
          ],
        ),
        Spacing.h(6),
        TextFormField(
          controller: _durationController,
          enabled: false, // Disable the field to make it read-only
          decoration: InputDecoration(
            hintText: 'Auto-calculated from times',
            hintStyle: MyTextTheme.mediumBCN.copyWith(
              color: AppColor.textSecondary,
              fontSize: 14.sp,
            ),
            border: OutlineInputBorder(
              borderRadius: AppRadius.all(8),
              borderSide: BorderSide(color: AppColor.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: AppRadius.all(8),
              borderSide: BorderSide(color: AppColor.borderColor),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: AppRadius.all(8),
              borderSide: BorderSide(
                color: AppColor.borderColor.withOpacity(0.5),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: AppRadius.all(8),
              borderSide: BorderSide(color: AppColor.primaryColor),
            ),
            contentPadding: AppPaddings.symmetric(h: 12, v: 12),
            filled: true,
            fillColor: AppColor.backgroundColor.withOpacity(0.5),
          ),
          style: MyTextTheme.mediumBCN.copyWith(
            color: AppColor.textSecondary,
            fontSize: 14.sp,
          ),
        ),
      ],
    );
  }

  Widget _buildDateField() {
    return GestureDetector(
      onTap: () => _selectDate(),
      child: Container(
        padding: AppPaddings.symmetric(h: 12, v: 10),
        decoration: BoxDecoration(
          color: AppColor.backgroundColor,
          borderRadius: AppRadius.all(8),
          border: Border.all(
            color: widget.subject.isValidDate
                ? AppColor.successColor.withOpacity(0.3)
                : AppColor.borderColor,
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.calendar_today_rounded,
              color: widget.subject.examDate.isNotEmpty
                  ? AppColor.primaryColor
                  : AppColor.textSecondary,
              size: 16.w,
            ),
            Spacing.w(8),
            Expanded(
              child: Text(
                widget.subject.examDate.isNotEmpty
                    ? _formatDate(widget.subject.examDate)
                    : 'mm/dd/yyyy',
                style: MyTextTheme.mediumBCN.copyWith(
                  color: widget.subject.examDate.isNotEmpty
                      ? AppColor.textPrimary
                      : AppColor.textSecondary,
                  fontSize: 12.sp,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeField({
    required String label,
    required String value,
    required Function(String) onChanged,
  }) {
    return GestureDetector(
      onTap: () => _selectTime(onChanged),
      child: Container(
        padding: AppPaddings.symmetric(h: 12, v: 10),
        decoration: BoxDecoration(
          color: AppColor.backgroundColor,
          borderRadius: AppRadius.all(8),
          border: Border.all(color: AppColor.borderColor),
        ),
        child: Row(
          children: [
            Icon(
              Icons.access_time_rounded,
              color: value.isNotEmpty
                  ? AppColor.primaryColor
                  : AppColor.textSecondary,
              size: 16.w,
            ),
            Spacing.w(8),
            Expanded(
              child: Text(
                value.isNotEmpty ? value : '--:-- --',
                style: MyTextTheme.mediumBCN.copyWith(
                  color: value.isNotEmpty
                      ? AppColor.textPrimary
                      : AppColor.textSecondary,
                  fontSize: 12.sp,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDurationField() {
    return TextFormField(
      controller: _durationController,
      enabled: false, // Disable the field to make it read-only
      decoration: InputDecoration(
        hintText: 'Auto-calculated',
        hintStyle: MyTextTheme.mediumBCN.copyWith(
          color: AppColor.textSecondary,
          fontSize: 12.sp,
        ),
        border: OutlineInputBorder(
          borderRadius: AppRadius.all(8),
          borderSide: BorderSide(color: AppColor.borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.all(8),
          borderSide: BorderSide(color: AppColor.borderColor),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.all(8),
          borderSide: BorderSide(color: AppColor.borderColor.withOpacity(0.5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.all(8),
          borderSide: BorderSide(color: AppColor.primaryColor),
        ),
        contentPadding: AppPaddings.symmetric(h: 12, v: 10),
        filled: true,
        fillColor: AppColor.backgroundColor.withOpacity(0.5),
        suffixIcon: Icon(
          Icons.calculate_rounded,
          color: AppColor.textSecondary,
          size: 16.w,
        ),
      ),
      style: MyTextTheme.mediumBCN.copyWith(
        color: AppColor.textSecondary,
        fontSize: 12.sp,
      ),
    );
  }

  Future<void> _selectDate() async {
    final today = DateTime.now();
    final tomorrow = today.add(const Duration(days: 1));

    final selectedDate = await showDatePicker(
      context: context,
      initialDate: widget.subject.examDate.isNotEmpty
          ? DateTime.tryParse(widget.subject.examDate) ?? tomorrow
          : tomorrow,
      firstDate: tomorrow, // Only allow future dates
      lastDate: DateTime(today.year + 1),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColor.primaryColor,
              onPrimary: Colors.white,
              surface: AppColor.surfaceColor,
              onSurface: AppColor.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (selectedDate != null) {
      final formattedDate = DateFormat('yyyy-MM-dd').format(selectedDate);
      widget.onDateChanged(widget.index, formattedDate);
    }
  }

  Future<void> _selectTime(Function(String) onChanged) async {
    final selectedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColor.primaryColor,
              onPrimary: Colors.white,
              surface: AppColor.surfaceColor,
              onSurface: AppColor.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (selectedTime != null) {
      final formattedTime = selectedTime.format(context);
      onChanged(formattedTime);

      // Schedule duration calculation to avoid setState during build
      Future.microtask(() {
        if (mounted) {
          _updateDuration();
        }
      });
    }
  }

  String _formatDate(String date) {
    try {
      final parsedDate = DateTime.parse(date);
      return DateFormat('MM/dd/yyyy').format(parsedDate);
    } catch (e) {
      return date;
    }
  }
}
