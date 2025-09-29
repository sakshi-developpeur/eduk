import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/app_manager/loading_widget.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/app_manager/my_text_field.dart';
import 'package:venture_edu_pro/app_manager/common/custom_dropdown.dart';
import '../controllers/teacher_feedback_controller.dart';

class TeacherFeedbackView extends BasePage<TeacherFeedbackController> {
  const TeacherFeedbackView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: MyAppbar(
        title: 'Teacher Feedback',
        action: [
          IconButton(
            onPressed: controller.clearForm,
            icon: Icon(Icons.clear),
            tooltip: 'Clear Form',
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading) {
          return const Center(child: LoadingWidget());
        }

        return SingleChildScrollView(
          padding: AppPaddings.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Form Card
              Container(
                padding: AppPaddings.all(20),
                decoration: BoxDecoration(
                  color: AppColor.surfaceColor,
                  borderRadius: AppRadius.all(12),
                  boxShadow: [
                    BoxShadow(
                      color: AppColor.shadowColor.withValues(alpha: 0.1),
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Teacher Selection Section
                    _buildSectionHeader('Teacher Selection', Icons.person),
                    Spacing.h(16),

                    // Teacher Dropdown
                    Obx(
                      () => CustomDropdown<dynamic>(
                        label: 'Select Teacher *',
                        value: controller.selectedTeacher.value,
                        items: controller.allTeachers
                            .map(
                              (teacher) => DropdownMenuItem(
                                value: teacher,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      controller.getTeacherDisplayName(teacher),
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      controller.getTeacherEmail(teacher),
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (value) => controller.selectTeacher(value),
                        displayText: (teacher) => teacher != null
                            ? controller.getTeacherDisplayName(teacher)
                            : '',
                      ),
                    ),

                    Spacing.h(20),

                    // Teacher Information Section
                    _buildSectionHeader('Teacher Information', Icons.info),
                    Spacing.h(16),

                    // Teacher Name
                    MyTextField(
                      controller: controller.teacherNameController,
                      headerText: 'Teacher Name *',
                      hintText: 'Enter teacher name',
                      readOnly: true, // Auto-populated from dropdown
                    ),

                    Spacing.h(16),

                    // Email
                    MyTextField(
                      controller: controller.emailController,
                      headerText: 'Email *',
                      hintText: 'Enter email address',
                      readOnly: true, // Auto-populated from dropdown
                    ),

                    Spacing.h(16),

                    // Contact
                    MyTextField(
                      controller: controller.contactController,
                      headerText: 'Contact *',
                      hintText: 'Enter contact number',
                      readOnly: true, // Auto-populated from dropdown
                    ),

                    Spacing.h(16),

                    // Position
                    MyTextField(
                      controller: controller.positionController,
                      headerText: 'Position *',
                      hintText: 'Enter position',
                    ),

                    Spacing.h(20),

                    // Interview Information Section
                    _buildSectionHeader(
                      'Interview Information',
                      Icons.calendar_today,
                    ),
                    Spacing.h(16),

                    // Interview Date
                    MyTextField(
                      controller: controller.interviewDateController,
                      headerText: 'Interview Date *',
                      hintText: 'YYYY-MM-DD',
                      readOnly: true,
                      onTap: () => _selectDate(context),
                    ),

                    Spacing.h(16),

                    // Interview Time
                    MyTextField(
                      controller: controller.interviewTimeController,
                      headerText: 'Interview Time *',
                      hintText: 'Select time (12-hour format)',
                      readOnly: true,
                      onTap: () => _selectTime(context),
                    ),

                    Spacing.h(16),

                    // Interview Mode
                    CustomDropdown<String>(
                      label: 'Interview Mode *',
                      value: controller.formData.value.interviewMode.isNotEmpty
                          ? controller.formData.value.interviewMode
                          : null,
                      items: controller.interviewModeOptions
                          .map(
                            (mode) => DropdownMenuItem(
                              value: mode,
                              child: Text(mode),
                            ),
                          )
                          .toList(),
                      onChanged: (value) => controller.updateFormField(
                        'interviewMode',
                        value ?? '',
                      ),
                    ),

                    Spacing.h(16),

                    // Interview Duration
                    MyTextField(
                      controller: controller.interviewDurationController,
                      headerText: 'Interview Duration *',
                      hintText: 'e.g., 1 hour, 30 minutes',
                    ),

                    Spacing.h(20),

                    // Interviewer Information Section
                    _buildSectionHeader(
                      'Interviewer Information',
                      Icons.person_pin,
                    ),
                    Spacing.h(16),

                    // Interviewer Name
                    MyTextField(
                      controller: controller.interviewrNameController,
                      headerText: 'Interviewer Name *',
                      hintText: 'Enter interviewer name',
                    ),

                    Spacing.h(16),

                    // Designation
                    MyTextField(
                      controller: controller.designationNameController,
                      headerText: 'Designation *',
                      hintText: 'Enter designation',
                    ),

                    Spacing.h(16),

                    // HR Name
                    MyTextField(
                      controller: controller.hrNameController,
                      headerText: 'HR Name *',
                      hintText: 'Enter HR name',
                    ),

                    Spacing.h(20),

                    // Department and Description Section
                    _buildSectionHeader(
                      'Additional Information',
                      Icons.description,
                    ),
                    Spacing.h(16),

                    // Department
                    CustomDropdown<String>(
                      label: 'Department *',
                      value: controller.formData.value.departmentName.isNotEmpty
                          ? controller.formData.value.departmentName
                          : null,
                      items: controller.departmentOptions
                          .map(
                            (dept) => DropdownMenuItem(
                              value: dept,
                              child: Text(dept),
                            ),
                          )
                          .toList(),
                      onChanged: (value) => controller.updateFormField(
                        'departmentName',
                        value ?? '',
                      ),
                    ),

                    Spacing.h(16),

                    // Description
                    MyTextField(
                      controller: controller.descriptionController,
                      headerText: 'Feedback Description *',
                      hintText: 'Enter detailed feedback description',
                      maxLine: 4,
                      minLine: 3,
                    ),

                    Spacing.h(30),

                    // Submit Button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: Obx(
                        () => ElevatedButton(
                          onPressed: controller.isFormValid.value
                              ? controller.submitFeedback
                              : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColor.primaryColor,
                            foregroundColor: AppColor.surfaceColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: AppRadius.all(8),
                            ),
                            elevation: 2,
                          ),
                          child: controller.isLoading
                              ? SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      AppColor.surfaceColor,
                                    ),
                                  ),
                                )
                              : Text(
                                  'Submit Feedback',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: AppColor.surfaceColor,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Spacing.h(20),

              // Help Text
              Container(
                padding: AppPaddings.all(16),
                decoration: BoxDecoration(
                  color: AppColor.primaryColor.withValues(alpha: 0.1),
                  borderRadius: AppRadius.all(8),
                  border: Border.all(
                    color: AppColor.primaryColor.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: AppColor.primaryColor,
                      size: 20,
                    ),
                    Spacing.w(12),
                    Expanded(
                      child: Text(
                        'Fields marked with * are required. Select a teacher to auto-populate basic information.',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColor.primaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: AppColor.primaryColor, size: 24),
        Spacing.w(12),
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColor.textPrimary,
          ),
        ),
      ],
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      final dateString = picked.toIso8601String().split('T')[0];
      controller.interviewDateController.text = dateString;
      controller.updateFormField('interviewDate', dateString);
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      // Convert to 12-hour format with AM/PM for display
      final String displayTime = _formatTime12Hour(picked);

      // Create ISO string for backend
      final DateTime now = DateTime.now();
      final DateTime selectedDateTime = DateTime(
        now.year,
        now.month,
        now.day,
        picked.hour,
        picked.minute,
      );
      final String isoString = selectedDateTime.toUtc().toIso8601String();

      // Display 12-hour format in UI
      controller.interviewTimeController.text = displayTime;
      // Send ISO string to backend - update formData directly
      controller.formData.value.interviewTime = isoString;
      controller.validateForm();

      // Debug print to verify
      print('Display time: $displayTime');
      print('ISO string for backend: $isoString');
    }
  }

  String _formatTime12Hour(TimeOfDay time) {
    final int hour = time.hour;
    final int minute = time.minute;

    final String period = hour >= 12 ? 'PM' : 'AM';
    final int displayHour = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);

    return '${displayHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $period';
  }
}
