import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../controllers/student_registration_controller.dart';

class PersonalInfoStep extends BasePage<StudentRegistrationController> {
  const PersonalInfoStep({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(24.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          _buildHeader(),

          SizedBox(height: 24.h),

          // Form fields
          _buildFormFields(controller),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Personal Information',
          style: MyTextTheme.largeBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          'Please provide the student\'s basic personal details',
          style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textSecondary),
        ),
      ],
    );
  }

  Widget _buildFormFields(StudentRegistrationController controller) {
    return Column(
      children: [
        // Name fields
        LayoutBuilder(
          builder: (context, constraints) {
            return constraints.maxWidth > 600
                ? Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          'First Name *',
                          'Enter first name',
                          controller.studentData.value.firstName,
                          controller.updateFirstName,
                          controller.firstNameError.value,
                          Icons.person_rounded,
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: _buildTextField(
                          'Last Name *',
                          'Enter last name',
                          controller.studentData.value.lastName,
                          controller.updateLastName,
                          controller.lastNameError.value,
                          Icons.person_rounded,
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      _buildTextField(
                        'First Name *',
                        'Enter first name',
                        controller.studentData.value.firstName,
                        controller.updateFirstName,
                        controller.firstNameError.value,
                        Icons.person_rounded,
                      ),
                      SizedBox(height: 16.h),
                      _buildTextField(
                        'Last Name *',
                        'Enter last name',
                        controller.studentData.value.lastName,
                        controller.updateLastName,
                        controller.lastNameError.value,
                        Icons.person_rounded,
                      ),
                    ],
                  );
          },
        ),

        SizedBox(height: 20.h),

        // Gender and DOB
        LayoutBuilder(
          builder: (context, constraints) {
            return constraints.maxWidth > 600
                ? Row(
                    children: [
                      Expanded(
                        child: _buildDropdownField(
                          'Gender *',
                          'Select gender',
                          controller.studentData.value.gender,
                          controller.genderOptions,
                          controller.updateGender,
                          Icons.wc_rounded,
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: Obx(
                          () => _buildDateField(
                            'Date of Birth *',
                            'Select date',
                            controller.studentData.value.dob,
                            controller.updateDOB,
                            Icons.calendar_today_rounded,
                          ),
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      _buildDropdownField(
                        'Gender *',
                        'Select gender',
                        controller.studentData.value.gender,
                        controller.genderOptions,
                        controller.updateGender,
                        Icons.wc_rounded,
                      ),
                      SizedBox(height: 16.h),
                      Obx(
                        () => _buildDateField(
                          'Date of Birth *',
                          'Select date',
                          controller.studentData.value.dob,
                          controller.updateDOB,
                          Icons.calendar_today_rounded,
                        ),
                      ),
                    ],
                  );
          },
        ),

        SizedBox(height: 20.h),

        // Contact fields
        LayoutBuilder(
          builder: (context, constraints) {
            return constraints.maxWidth > 600
                ? Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          'Email *',
                          'Enter email address',
                          controller.studentData.value.email,
                          controller.updateEmail,
                          controller.emailError.value,
                          Icons.email_rounded,
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: _buildTextField(
                          'Mobile Number *',
                          'Enter 10-digit mobile number',
                          controller.studentData.value.mobileNumber,
                          controller.updatePhone,
                          controller.phoneError.value,
                          Icons.phone_rounded,
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      _buildTextField(
                        'Email *',
                        'Enter email address',
                        controller.studentData.value.email,
                        controller.updateEmail,
                        controller.emailError.value,
                        Icons.email_rounded,
                      ),
                      SizedBox(height: 16.h),
                      _buildTextField(
                        'Mobile Number *',
                        'Enter 10-digit mobile number',
                        controller.studentData.value.mobileNumber,
                        controller.updatePhone,
                        controller.phoneError.value,
                        Icons.phone_rounded,
                      ),
                    ],
                  );
          },
        ),

        SizedBox(height: 20.h),

        // Aadhar and Blood Group
        LayoutBuilder(
          builder: (context, constraints) {
            return constraints.maxWidth > 600
                ? Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          'Aadhar Number',
                          'Enter 12-digit Aadhar number',
                          controller.studentData.value.aadharNumber,
                          controller.updateAadhar,
                          controller.aadharError.value,
                          Icons.credit_card_rounded,
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: _buildDropdownField(
                          'Blood Group',
                          'Select blood group',
                          controller.studentData.value.bloodGroup,
                          controller.bloodGroupOptions,
                          (value) =>
                              controller.studentData.value.bloodGroup = value,
                          Icons.bloodtype_rounded,
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      _buildTextField(
                        'Aadhar Number',
                        'Enter 12-digit Aadhar number',
                        controller.studentData.value.aadharNumber,
                        controller.updateAadhar,
                        controller.aadharError.value,
                        Icons.credit_card_rounded,
                      ),
                      SizedBox(height: 16.h),
                      _buildDropdownField(
                        'Blood Group',
                        'Select blood group',
                        controller.studentData.value.bloodGroup,
                        controller.bloodGroupOptions,
                        (value) =>
                            controller.studentData.value.bloodGroup = value,
                        Icons.bloodtype_rounded,
                      ),
                    ],
                  );
          },
        ),
      ],
    );
  }

  Widget _buildReadOnlyField(String label, String value, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: MyTextTheme.smallBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: AppColor.backgroundColor,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: AppColor.borderColor),
          ),
          child: Row(
            children: [
              Icon(icon, color: AppColor.textSecondary, size: 20.sp),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  value,
                  style: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTextField(
    String label,
    String hint,
    String value,
    Function(String) onChanged,
    String error,
    IconData icon,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: MyTextTheme.smallBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        TextField(
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: AppColor.textSecondary),
            errorText: error.isNotEmpty ? error : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: AppColor.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: AppColor.borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: AppColor.primaryColor),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: AppColor.errorColor),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 12.h,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField(
    String label,
    String hint,
    String value,
    List<String> options,
    Function(String) onChanged,
    IconData icon,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: MyTextTheme.smallBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        DropdownButtonFormField<String>(
          value: value.isNotEmpty ? value : null,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: AppColor.textSecondary),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: AppColor.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: AppColor.borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: AppColor.primaryColor),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 12.h,
            ),
          ),
          items: options.map((String option) {
            return DropdownMenuItem<String>(
              value: option,
              child: Text(option, overflow: TextOverflow.ellipsis),
            );
          }).toList(),
          onChanged: (String? newValue) {
            if (newValue != null) {
              onChanged(newValue);
            }
          },
        ),
      ],
    );
  }

  Widget _buildDateField(
    String label,
    String hint,
    String value,
    Function(String) onChanged,
    IconData icon,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: MyTextTheme.smallBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        GestureDetector(
          onTap: () async {
            final DateTime? picked = await showDatePicker(
              context: Get.context!,
              initialDate: DateTime.now().subtract(
                const Duration(days: 365 * 18),
              ),
              firstDate: DateTime(1900),
              lastDate: DateTime.now(),
            );
            if (picked != null) {
              onChanged(picked.toIso8601String().split('T')[0]);
            }
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: BoxDecoration(
              border: Border.all(color: AppColor.borderColor),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              children: [
                Icon(icon, color: AppColor.textSecondary, size: 20.sp),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    value.isNotEmpty ? value : hint,
                    style: MyTextTheme.mediumBCN.copyWith(
                      color: value.isNotEmpty
                          ? AppColor.textPrimary
                          : AppColor.textSecondary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(
                  Icons.calendar_today_rounded,
                  color: AppColor.textSecondary,
                  size: 20.sp,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
