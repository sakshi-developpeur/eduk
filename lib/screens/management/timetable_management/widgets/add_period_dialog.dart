import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/data_modal/period_time_model.dart';
import 'package:venture_edu_pro/data_modal/subject_model.dart';
import 'package:venture_edu_pro/data_modal/teacher_models.dart';

class AddPeriodDialog extends StatefulWidget {
  final Function(int, int, int) onSave;
  final List<PeriodTimeModel> periods;
  final List<SubjectModel> subjects;
  final List<TeacherModel> teachers;
  final String selectedDay;

  const AddPeriodDialog({
    super.key,
    required this.onSave,
    required this.periods,
    required this.subjects,
    required this.teachers,
    required this.selectedDay,
  });

  @override
  State<AddPeriodDialog> createState() => _AddPeriodDialogState();
}

class _AddPeriodDialogState extends State<AddPeriodDialog> {
  final _formKey = GlobalKey<FormState>();
  
  PeriodTimeModel? selectedPeriod;
  SubjectModel? selectedSubject;
  TeacherModel? selectedTeacher;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
      ),
      insetPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
      child: Container(
        width: double.infinity,
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.7,
          maxWidth: MediaQuery.of(context).size.width * 0.9,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(),
            Flexible(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDayInfo(),
                      SizedBox(height: 12.h),
                      _buildPeriodDropdown(),
                      SizedBox(height: 10.h),
                      _buildSubjectDropdown(),
                      SizedBox(height: 10.h),
                      _buildTeacherDropdown(),
                    ],
                  ),
                ),
              ),
            ),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColor.primaryColor, AppColor.primaryColor.withOpacity(0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(
              Icons.schedule_rounded,
              color: Colors.white,
              size: 20.w,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              'Add Period',
              style: MyTextTheme.largeBCB.copyWith(
                fontSize: 18.sp,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(Icons.close_rounded, color: Colors.white),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  Widget _buildDayInfo() {
    return Container(
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColor.primaryColor.withOpacity(0.1), AppColor.primaryColor.withOpacity(0.05)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColor.primaryColor.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.calendar_today_rounded,
            color: AppColor.primaryColor,
            size: 20.w,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Selected Day',
                  style: MyTextTheme.smallBCN.copyWith(
                    fontSize: 12.sp,
                    color: const Color(0xFF64748B),
                  ),
                ),
                SizedBox(height: 1.h),
                Text(
                  widget.selectedDay,
                  style: MyTextTheme.mediumBCB.copyWith(
                    fontSize: 15.sp,
                    color: AppColor.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPeriodDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Period *',
          style: MyTextTheme.mediumBCB.copyWith(
            fontSize: 14.sp,
            color: const Color(0xFF374151),
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        DropdownButtonFormField<PeriodTimeModel>(
          value: selectedPeriod,
          isExpanded: true,
          selectedItemBuilder: (BuildContext context) {
            return widget.periods.map<Widget>((PeriodTimeModel period) {
              return Container(
                alignment: Alignment.centerLeft,
                child: Text(
                  period.periodName,
                  style: MyTextTheme.mediumBCB.copyWith(
                    fontSize: 14.sp,
                    color: const Color(0xFF1E293B),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }).toList();
          },
          decoration: InputDecoration(
            hintText: 'Select period',
            hintStyle: MyTextTheme.mediumBCN.copyWith(
              fontSize: 14.sp,
              color: const Color(0xFF94A3B8),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: AppColor.primaryColor, width: 2),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),
            filled: true,
            fillColor: const Color(0xFFF8FAFC),
          ),
          items: widget.periods.map((period) {
            return DropdownMenuItem<PeriodTimeModel>(
              value: period,
              child: Container(
                width: double.infinity,
                height: 50.h,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      period.periodName,
                      style: MyTextTheme.mediumBCB.copyWith(
                        fontSize: 12.sp,
                        color: const Color(0xFF1E293B),
                        height: 1.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 1.h),
                    Text(
                      '${period.startTime} - ${period.endTime}',
                      style: MyTextTheme.smallBCN.copyWith(
                        fontSize: 10.sp,
                        color: const Color(0xFF64748B),
                        height: 1.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
          onChanged: (period) {
            setState(() {
              selectedPeriod = period;
            });
          },
          validator: (value) {
            if (value == null) {
              return 'Please select a period';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildSubjectDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Subject *',
          style: MyTextTheme.mediumBCB.copyWith(
            fontSize: 14.sp,
            color: const Color(0xFF374151),
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        DropdownButtonFormField<SubjectModel>(
          value: selectedSubject,
          isExpanded: true,
          decoration: InputDecoration(
            hintText: 'Select subject',
            hintStyle: MyTextTheme.mediumBCN.copyWith(
              fontSize: 14.sp,
              color: const Color(0xFF94A3B8),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: AppColor.primaryColor, width: 2),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),
            filled: true,
            fillColor: const Color(0xFFF8FAFC),
          ),
          items: widget.subjects.map((subject) {
            return DropdownMenuItem<SubjectModel>(
              value: subject,
              child: Container(
                width: double.infinity,
                child: Row(
                  children: [
                    Icon(
                      Icons.book_rounded,
                      color: const Color(0xFF3B82F6),
                      size: 16.w,
                    ),
                    SizedBox(width: 8.w),
                    Flexible(
                      child: Text(
                        subject.subjectName,
                        style: MyTextTheme.mediumBCB.copyWith(
                          fontSize: 14.sp,
                          color: const Color(0xFF1E293B),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
          onChanged: (subject) {
            setState(() {
              selectedSubject = subject;
            });
          },
          validator: (value) {
            if (value == null) {
              return 'Please select a subject';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildTeacherDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Teacher *',
          style: MyTextTheme.mediumBCB.copyWith(
            fontSize: 14.sp,
            color: const Color(0xFF374151),
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        DropdownButtonFormField<TeacherModel>(
          value: selectedTeacher,
          isExpanded: true,
          decoration: InputDecoration(
            hintText: 'Select teacher',
            hintStyle: MyTextTheme.mediumBCN.copyWith(
              fontSize: 14.sp,
              color: const Color(0xFF94A3B8),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: const BorderSide(color: AppColor.primaryColor, width: 2),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),
            filled: true,
            fillColor: const Color(0xFFF8FAFC),
          ),
          items: widget.teachers.map((teacher) {
            return DropdownMenuItem<TeacherModel>(
              value: teacher,
              child: Container(
                width: double.infinity,
                child: Row(
                  children: [
                    Icon(
                      Icons.person_rounded,
                      color: const Color(0xFF8B5CF6),
                      size: 16.w,
                    ),
                    SizedBox(width: 8.w),
                    Flexible(
                      child: Text(
                        teacher.teacherName,
                        style: MyTextTheme.mediumBCB.copyWith(
                          fontSize: 14.sp,
                          color: const Color(0xFF1E293B),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
          onChanged: (teacher) {
            setState(() {
              selectedTeacher = teacher;
            });
          },
          validator: (value) {
            if (value == null) {
              return 'Please select a teacher';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20.r),
          bottomRight: Radius.circular(20.r),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => Get.back(),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFFE2E8F0)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 14.h),
              ),
              child: Text(
                'Cancel',
                style: MyTextTheme.mediumBCB.copyWith(
                  fontSize: 14.sp,
                  color: const Color(0xFF64748B),
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColor.primaryColor, AppColor.primaryColor.withOpacity(0.8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: ElevatedButton(
                onPressed: _savePeriod,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                ),
                child: Text(
                  'Add Period',
                  style: MyTextTheme.mediumBCB.copyWith(
                    fontSize: 14.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _savePeriod() {
    if (_formKey.currentState!.validate()) {
      widget.onSave(
        selectedPeriod!.periodId,
        selectedSubject!.subjectId,
        selectedTeacher!.teacherId ?? 0,
      );
      Get.back();
    }
  }
}
