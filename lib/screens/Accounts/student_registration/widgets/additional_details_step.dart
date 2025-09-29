import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../data_modal/student_registration_models.dart';
import '../controllers/student_registration_controller.dart';

class AdditionalDetailsStep extends StatelessWidget {
  const AdditionalDetailsStep({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StudentRegistrationController>(
      builder: (controller) {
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
      },
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Additional Details',
          style: MyTextTheme.largeBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          'Provide additional information about transport, health, and other details',
          style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textSecondary),
        ),
      ],
    );
  }

  Widget _buildFormFields(StudentRegistrationController controller) {
    return Column(
      children: [
        // Transport Section
        _buildSectionHeader('Transport Details', Icons.directions_bus_rounded),
        SizedBox(height: 16.h),

        Obx(
          () => SwitchListTile(
            value: controller.studentData.value.transportRequired,
            onChanged: controller.toggleTransportRequired,
            title: Text(
              'Transport Required',
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textPrimary,
              ),
            ),
            subtitle: Text(
              'Select if student needs transport facility',
              style: MyTextTheme.smallBCN.copyWith(
                color: AppColor.textSecondary,
              ),
            ),
            contentPadding: EdgeInsets.zero,
          ),
        ),

        Obx(() {
          if (controller.studentData.value.transportRequired) {
            return Column(
              children: [
                SizedBox(height: 16.h),
                _buildTransportDropdown(controller),
              ],
            );
          }
          return const SizedBox.shrink();
        }),

        SizedBox(height: 24.h),

        // Hostel Section
        _buildSectionHeader('Hostel Details', Icons.home_work_rounded),
        SizedBox(height: 16.h),

        Obx(
          () => SwitchListTile(
            value: controller.studentData.value.hostelRequired,
            onChanged: controller.toggleHostelRequired,
            title: Text(
              'Hostel Required',
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textPrimary,
              ),
            ),
            subtitle: Text(
              'Select if student needs hostel facility',
              style: MyTextTheme.smallBCN.copyWith(
                color: AppColor.textSecondary,
              ),
            ),
            contentPadding: EdgeInsets.zero,
          ),
        ),

        Obx(() {
          if (controller.studentData.value.hostelRequired) {
            return Column(
              children: [
                SizedBox(height: 16.h),
                _buildTextField(
                  'Hostel Fees',
                  'Enter monthly hostel fees',
                  controller.studentData.value.hostelFees.toString(),
                  (value) => controller.studentData.value.hostelFees =
                      double.tryParse(value) ?? 0.0,
                  Icons.attach_money_rounded,
                ),
              ],
            );
          }
          return const SizedBox.shrink();
        }),

        SizedBox(height: 24.h),

        // Health Information
        _buildSectionHeader(
          'Health Information',
          Icons.health_and_safety_rounded,
        ),
        SizedBox(height: 16.h),

        LayoutBuilder(
          builder: (context, constraints) {
            return constraints.maxWidth > 600
                ? Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          'Religion',
                          'Enter religion',
                          controller.studentData.value.religion,
                          (value) =>
                              controller.studentData.value.religion = value,
                          Icons.church_rounded,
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
                        'Religion',
                        'Enter religion',
                        controller.studentData.value.religion,
                        (value) =>
                            controller.studentData.value.religion = value,
                        Icons.church_rounded,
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

        SizedBox(height: 16.h),

        _buildTextField(
          'Allergic to Something',
          'Enter any allergies (if any)',
          controller.studentData.value.allergicToSomething,
          (value) => controller.studentData.value.allergicToSomething = value,
          Icons.warning_rounded,
        ),

        SizedBox(height: 16.h),

        _buildTextField(
          'Regular Medication',
          'Enter any regular medication (if any)',
          controller.studentData.value.anyMeditationRegularly,
          (value) =>
              controller.studentData.value.anyMeditationRegularly = value,
          Icons.medication_rounded,
        ),

        SizedBox(height: 16.h),

        Obx(
          () => SwitchListTile(
            value: controller.studentData.value.disabled,
            onChanged: (value) => controller.studentData.value.disabled = value,
            title: Text(
              'Disabled',
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textPrimary,
              ),
            ),
            subtitle: Text(
              'Select if student has any disability',
              style: MyTextTheme.smallBCN.copyWith(
                color: AppColor.textSecondary,
              ),
            ),
            contentPadding: EdgeInsets.zero,
          ),
        ),

        SizedBox(height: 24.h),

        // Login Credentials
        _buildSectionHeader('Login Credentials', Icons.lock_rounded),
        SizedBox(height: 16.h),

        _buildTextField(
          'Email',
          'Enter email for login',
          controller.studentData.value.email,
          controller.updateEmail,
          Icons.email_rounded,
        ),

        SizedBox(height: 16.h),

        _buildTextField(
          'Password',
          'Enter password for login',
          controller.studentData.value.password,
          (value) => controller.studentData.value.password = value,
          Icons.lock_rounded,
          isPassword: true,
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: AppColor.primaryColor, size: 20.sp),
        SizedBox(width: 8.w),
        Text(
          title,
          style: MyTextTheme.mediumBCB.copyWith(
            color: AppColor.primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildTransportDropdown(StudentRegistrationController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Transport Route *',
          style: MyTextTheme.smallBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        Obx(
          () => DropdownButtonFormField<TransportModel>(
            value: controller.selectedTransport.value,
            decoration: InputDecoration(
              hintText: 'Select transport route',
              prefixIcon: Icon(
                Icons.directions_bus_rounded,
                color: AppColor.textSecondary,
              ),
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
            items: controller.transportOptions.map((TransportModel transport) {
              return DropdownMenuItem<TransportModel>(
                value: transport,
                child: Text(transport.displayText),
              );
            }).toList(),
            onChanged: (TransportModel? newValue) {
              controller.selectTransport(newValue);
            },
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
    IconData icon, {
    bool isPassword = false,
  }) {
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
          obscureText: isPassword,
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
            return DropdownMenuItem<String>(value: option, child: Text(option));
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
}
