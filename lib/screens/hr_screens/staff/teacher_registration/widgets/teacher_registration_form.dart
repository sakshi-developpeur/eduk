import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/value/dimension.dart';
import '../../../../../app_manager/utils/app_color.dart';
import '../../../../../app_manager/common/my_text_theme.dart';
import '../../../../../app_manager/my_text_field.dart';
import '../../../../../app_manager/common/custom_dropdown.dart';
import '../../../../../data_modal/teacher_models.dart';
import '../../controllers/teacher_registration_controller.dart';

class TeacherRegistrationForm extends StatelessWidget {
  final TeacherFormData formData;
  final List<String> titleOptions;
  final List<String> genderOptions;
  final List<String> bloodGroupOptions;
  final List<String> maritalStatusOptions;
  final List<String> nationalityOptions;
  final List<String> degreeOptions;
  final List<String> yesNoOptions;
  final List<String> roleOptions;
  final Function(String, dynamic) onFieldChanged;
  final VoidCallback onSubmit;
  final bool isEditMode;
  final TeacherRegistrationController controller;

  const TeacherRegistrationForm({
    super.key,
    required this.formData,
    required this.titleOptions,
    required this.genderOptions,
    required this.bloodGroupOptions,
    required this.maritalStatusOptions,
    required this.nationalityOptions,
    required this.degreeOptions,
    required this.yesNoOptions,
    required this.roleOptions,
    required this.onFieldChanged,
    required this.onSubmit,
    required this.controller,
    this.isEditMode = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Personal Information Section
          _buildSectionHeader('Personal Information', Icons.person_rounded),
          Spacing.h(16),

          // Title
          CustomDropdown<String>(
            label: 'Title',
            value: formData.title.isNotEmpty ? formData.title : null,
            items: titleOptions
                .map(
                  (title) => DropdownMenuItem(value: title, child: Text(title)),
                )
                .toList(),
            onChanged: (value) => onFieldChanged('title', value ?? ''),
            isRequired: true,
          ),

          Spacing.h(16),

          // First Name
          MyTextField(
            controller: controller.firstNameController,
            onChanged: (value) => onFieldChanged('firstName', value),
            hintText: 'First Name',
            headerText: 'First Name',
          ),

          Spacing.h(16),

          // Middle Name
          MyTextField(
            controller: controller.middleNameController,
            onChanged: (value) => onFieldChanged('middleName', value),
            hintText: 'Middle Name',
            headerText: 'Middle Name',
          ),

          Spacing.h(16),

          // Last Name
          MyTextField(
            controller: controller.lastNameController,
            onChanged: (value) => onFieldChanged('lastName', value),
            hintText: 'Last Name',
            headerText: 'Last Name',
          ),

          Spacing.h(16),

          // Date of Birth
          MyTextField(
            controller: controller.dobController,
            onChanged: (value) {
              onFieldChanged('dob', value);
              print('dobbbbbbbbbbb: $value');
            },
            readOnly: true,
            hintText: 'YYYY-MM-DD',
            headerText: 'Date of Birth',
            onTap: () => _selectDate(context),
          ),

          Spacing.h(16),

          // Gender
          CustomDropdown<String>(
            label: 'Gender',
            value: formData.gender.isNotEmpty ? formData.gender : null,
            items: genderOptions
                .map(
                  (gender) =>
                      DropdownMenuItem(value: gender, child: Text(gender)),
                )
                .toList(),
            onChanged: (value) => onFieldChanged('gender', value ?? ''),
            isRequired: true,
          ),

          Spacing.h(16),

          // Blood Group
          CustomDropdown<String>(
            label: 'Blood Group',
            value: formData.bloodGroup.isNotEmpty ? formData.bloodGroup : null,
            items: bloodGroupOptions
                .map(
                  (bloodGroup) => DropdownMenuItem(
                    value: bloodGroup,
                    child: Text(bloodGroup),
                  ),
                )
                .toList(),
            onChanged: (value) => onFieldChanged('bloodGroup', value ?? ''),
          ),

          Spacing.h(16),

          // Marital Status
          CustomDropdown<String>(
            label: 'Marital Status',
            value: formData.maritalStatus.isNotEmpty
                ? formData.maritalStatus
                : null,
            items: maritalStatusOptions
                .map(
                  (status) =>
                      DropdownMenuItem(value: status, child: Text(status)),
                )
                .toList(),
            onChanged: (value) => onFieldChanged('maritalStatus', value ?? ''),
          ),

          Spacing.h(16),

          // Nationality
          CustomDropdown<String>(
            label: 'Nationality',
            value: formData.nationality.isNotEmpty
                ? formData.nationality
                : null,
            items: nationalityOptions
                .map(
                  (nationality) => DropdownMenuItem(
                    value: nationality,
                    child: Text(nationality),
                  ),
                )
                .toList(),
            onChanged: (value) => onFieldChanged('nationality', value ?? ''),
          ),

          Spacing.h(16),

          // Contact Number
          MyTextField(
            controller: controller.contactController,
            onChanged: (value) => onFieldChanged('contact', value),
            hintText: 'Contact Number',
            headerText: 'Contact Number',
            keyboardType: TextInputType.phone,
          ),

          Spacing.h(24),

          // Family Information Section
          _buildSectionHeader(
            'Family Information',
            Icons.family_restroom_rounded,
          ),
          Spacing.h(16),

          // Father's Name
          MyTextField(
            controller: controller.fatherNameController,
            onChanged: (value) => onFieldChanged('fatherName', value),
            hintText: 'Father\'s Name',
            headerText: 'Father\'s Name',
          ),

          Spacing.h(16),

          // Mother's Name
          MyTextField(
            controller: controller.motherNameController,
            onChanged: (value) => onFieldChanged('motherName', value),
            hintText: 'Mother\'s Name',
            headerText: 'Mother\'s Name',
          ),

          Spacing.h(24),

          // Education Information Section
          _buildSectionHeader('Education Information', Icons.school_rounded),
          Spacing.h(16),

          // Highest Degree
          CustomDropdown<String>(
            label: 'Highest Degree',
            value: formData.highestDegree.isNotEmpty
                ? formData.highestDegree
                : null,
            items: degreeOptions
                .map(
                  (degree) =>
                      DropdownMenuItem(value: degree, child: Text(degree)),
                )
                .toList(),
            onChanged: (value) => onFieldChanged('highestDegree', value ?? ''),
            isRequired: true,
          ),

          Spacing.h(16),

          // Specialization
          MyTextField(
            controller: controller.specializationController,
            onChanged: (value) => onFieldChanged('specialization', value),
            hintText: 'Specialization',
            headerText: 'Specialization',
          ),

          Spacing.h(16),

          // Teaching Experience
          MyTextField(
            controller: controller.teachingExperienceController,
            onChanged: (value) => onFieldChanged('teachingExperience', value),
            hintText: 'Teaching Experience',
            headerText: 'Teaching Experience',
          ),

          Spacing.h(16),

          // Skills
          MyTextField(
            controller: controller.skillsController,
            onChanged: (value) => onFieldChanged('skills', value),
            hintText: 'Skills',
            headerText: 'Skills',
          ),

          Spacing.h(16),

          // Major Subject
          MyTextField(
            controller: controller.majorSubjectController,
            onChanged: (value) => onFieldChanged('majorSubject', value),
            hintText: 'Major Subject',
            headerText: 'Major Subject',
          ),

          Spacing.h(16),

          // Minor Subject
          MyTextField(
            controller: controller.minorSubjectController,
            onChanged: (value) => onFieldChanged('minorSubject', value),
            hintText: 'Minor Subject',
            headerText: 'Minor Subject',
          ),

          Spacing.h(24),

          // Health Information Section
          _buildSectionHeader(
            'Health Information',
            Icons.health_and_safety_rounded,
          ),
          Spacing.h(16),

          // Disabled
          CustomDropdown<String>(
            label: 'Disabled',
            value: formData.disabled.isNotEmpty ? formData.disabled : null,
            items: yesNoOptions
                .map(
                  (option) =>
                      DropdownMenuItem(value: option, child: Text(option)),
                )
                .toList(),
            onChanged: (value) => onFieldChanged('disabled', value ?? ''),
          ),

          Spacing.h(16),

          // Allergic to
          MyTextField(
            controller: controller.allergicController,
            onChanged: (value) => onFieldChanged('allergic', value),
            hintText: 'Allergic to',
            headerText: 'Allergic to',
          ),

          Spacing.h(16),

          CustomDropdown<String>(
            label: 'Meditation Regularly',
            value: formData.anyMeditationRegularly.isNotEmpty
                ? formData.anyMeditationRegularly
                : null,
            items: yesNoOptions
                .map(
                  (option) =>
                      DropdownMenuItem(value: option, child: Text(option)),
                )
                .toList(),
            onChanged: (value) =>
                onFieldChanged('anyMeditationRegularly', value ?? ''),
          ),

          Spacing.h(24),

          // Salary Information Section
          _buildSectionHeader(
            'Salary Information',
            Icons.account_balance_wallet_rounded,
          ),
          Spacing.h(16),

          // Basic Salary
          MyTextField(
            controller: controller.basicSalaryController,
            onChanged: (value) => onFieldChanged('basicSalary', value),
            hintText: 'Basic Salary',
            headerText: 'Basic Salary',
            keyboardType: TextInputType.number,
          ),

          Spacing.h(16),

          // Allowance
          MyTextField(
            controller: controller.allowanceController,
            onChanged: (value) => onFieldChanged('allowance', value),
            hintText: 'Allowance',
            headerText: 'Allowance',
            keyboardType: TextInputType.number,
          ),

          Spacing.h(16),

          // // Class Name
          // MyTextField(
          //   controller: controller.classNameController,
          //   onChanged: (value) => onFieldChanged('className', value),
          //   hintText: 'Class Name',
          //   headerText: 'Class Name',
          // ),

          // Spacing.h(16),

          // // Section Name
          // MyTextField(
          //   controller: controller.sectionNameController,
          //   onChanged: (value) => onFieldChanged('sectionName', value),
          //   hintText: 'Section Name',
          //   headerText: 'Section Name',
          // ),
          Spacing.h(16),

          MyTextField(
            controller: controller.monthlyPaidLeaveQuotaController,
            onChanged: (value) =>
                onFieldChanged('monthlyPaidLeaveQuota', value),
            hintText: 'Monthly Paid Leave Quota',
            headerText: 'Monthly Paid Leave Quota',
            keyboardType: TextInputType.number,
          ),

          Spacing.h(24),

          // Bank Information Section
          _buildSectionHeader(
            'Bank Information',
            Icons.account_balance_rounded,
          ),
          Spacing.h(16),

          // Bank Name
          MyTextField(
            controller: controller.bankNameController,
            onChanged: (value) => onFieldChanged('bankName', value),
            hintText: 'Bank Name',
            headerText: 'Bank Name',
          ),

          Spacing.h(16),

          // Account Number
          MyTextField(
            controller: controller.accountNumberController,
            onChanged: (value) => onFieldChanged('accountNumber', value),
            hintText: 'Account Number',
            headerText: 'Account Number',
            keyboardType: TextInputType.number,
          ),

          Spacing.h(16),

          MyTextField(
            controller: controller.ifscCodeController,
            onChanged: (value) => onFieldChanged('ifscCode', value),
            hintText: 'IFSC Code',
            headerText: 'IFSC Code',
          ),

          Spacing.h(24),

          // Login Information Section
          _buildSectionHeader('Login Information', Icons.lock_rounded),
          Spacing.h(16),

          // Email Address
          MyTextField(
            controller: controller.emailController,
            onChanged: (value) => onFieldChanged('email', value),
            hintText: 'Email Address',
            headerText: 'Email Address',
            keyboardType: TextInputType.emailAddress,
          ),

          Spacing.h(16),

          MyTextField(
            controller: controller.passwordController,
            onChanged: (value) => onFieldChanged('password', value),
            hintText: 'Password',
            isPasswordField: true,
            headerText: 'Password',
          ),

          Spacing.h(16),

          // Role
          CustomDropdown<String>(
            label: 'Role',
            value: formData.roles.isNotEmpty ? formData.roles.first : null,
            items: roleOptions
                .map((role) => DropdownMenuItem(value: role, child: Text(role)))
                .toList(),
            onChanged: (value) => onFieldChanged('roles', [value ?? '']),
            isRequired: true,
          ),

          Spacing.h(16),

          // Status
          MyTextField(
            controller: controller.statusController,
            onChanged: (value) => onFieldChanged('status', value),
            hintText: 'Status',
            headerText: 'Status',
          ),

          Spacing.h(32),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: AppColor.primaryColor, size: 24.sp),
        Spacing.w(12),
        Text(title, style: MyTextTheme.bold(18, AppColor.textPrimary)),
      ],
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      final dateString = picked.toIso8601String().split('T')[0];
      print('picked: $dateString');

      // Update the controller directly
      controller.dobController.text = dateString;

      // Also update the form data
      onFieldChanged('dob', dateString);
    }
  }
}
