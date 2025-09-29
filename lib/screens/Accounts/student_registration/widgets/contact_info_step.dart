import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../controllers/student_registration_controller.dart';

class ContactInfoStep extends StatelessWidget {
  const ContactInfoStep({super.key});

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
          'Contact Information',
          style: MyTextTheme.largeBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          'Provide contact details and address information',
          style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textSecondary),
        ),
      ],
    );
  }

  Widget _buildFormFields(StudentRegistrationController controller) {
    return Column(
      children: [
        // Father's Information
        _buildSectionHeader('Father\'s Information', Icons.man_rounded),
        SizedBox(height: 16.h),

        LayoutBuilder(
          builder: (context, constraints) {
            return constraints.maxWidth > 600
                ? Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          'Father\'s Name *',
                          'Enter father\'s name',
                          controller.studentData.value.fatherName,
                          controller.updateFatherName,
                          Icons.person_rounded,
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: _buildTextField(
                          'Father\'s Contact *',
                          'Enter father\'s mobile',
                          controller.studentData.value.fatherContact,
                          controller.updateFatherContact,
                          Icons.phone_rounded,
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      _buildTextField(
                        'Father\'s Name *',
                        'Enter father\'s name',
                        controller.studentData.value.fatherName,
                        controller.updateFatherName,
                        Icons.person_rounded,
                      ),
                      SizedBox(height: 16.h),
                      _buildTextField(
                        'Father\'s Contact *',
                        'Enter father\'s mobile',
                        controller.studentData.value.fatherContact,
                        controller.updateFatherContact,
                        Icons.phone_rounded,
                      ),
                    ],
                  );
          },
        ),

        SizedBox(height: 16.h),

        LayoutBuilder(
          builder: (context, constraints) {
            return constraints.maxWidth > 600
                ? Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          'Father\'s Occupation',
                          'Enter occupation',
                          controller.studentData.value.fatherOccupation,
                          (value) =>
                              controller.studentData.value.fatherOccupation =
                                  value,
                          Icons.work_rounded,
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: _buildTextField(
                          'Father\'s Income',
                          'Enter annual income',
                          controller.studentData.value.fatherIncome,
                          (value) =>
                              controller.studentData.value.fatherIncome = value,
                          Icons.attach_money_rounded,
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      _buildTextField(
                        'Father\'s Occupation',
                        'Enter occupation',
                        controller.studentData.value.fatherOccupation,
                        (value) =>
                            controller.studentData.value.fatherOccupation =
                                value,
                        Icons.work_rounded,
                      ),
                      SizedBox(height: 16.h),
                      _buildTextField(
                        'Father\'s Income',
                        'Enter annual income',
                        controller.studentData.value.fatherIncome,
                        (value) =>
                            controller.studentData.value.fatherIncome = value,
                        Icons.attach_money_rounded,
                      ),
                    ],
                  );
          },
        ),

        SizedBox(height: 24.h),

        // Mother's Information
        _buildSectionHeader('Mother\'s Information', Icons.woman_rounded),
        SizedBox(height: 16.h),

        LayoutBuilder(
          builder: (context, constraints) {
            return constraints.maxWidth > 600
                ? Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          'Mother\'s Name *',
                          'Enter mother\'s name',
                          controller.studentData.value.motherName,
                          controller.updateMotherName,
                          Icons.person_rounded,
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: _buildTextField(
                          'Mother\'s Contact *',
                          'Enter mother\'s mobile',
                          controller.studentData.value.motherContact,
                          controller.updateMotherContact,
                          Icons.phone_rounded,
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      _buildTextField(
                        'Mother\'s Name *',
                        'Enter mother\'s name',
                        controller.studentData.value.motherName,
                        controller.updateMotherName,
                        Icons.person_rounded,
                      ),
                      SizedBox(height: 16.h),
                      _buildTextField(
                        'Mother\'s Contact *',
                        'Enter mother\'s mobile',
                        controller.studentData.value.motherContact,
                        controller.updateMotherContact,
                        Icons.phone_rounded,
                      ),
                    ],
                  );
          },
        ),

        SizedBox(height: 16.h),

        LayoutBuilder(
          builder: (context, constraints) {
            return constraints.maxWidth > 600
                ? Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          'Mother\'s Occupation',
                          'Enter occupation',
                          controller.studentData.value.motherOccupation,
                          (value) =>
                              controller.studentData.value.motherOccupation =
                                  value,
                          Icons.work_rounded,
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: _buildTextField(
                          'Mother\'s Income',
                          'Enter annual income',
                          controller.studentData.value.motherIncome,
                          (value) =>
                              controller.studentData.value.motherIncome = value,
                          Icons.attach_money_rounded,
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      _buildTextField(
                        'Mother\'s Occupation',
                        'Enter occupation',
                        controller.studentData.value.motherOccupation,
                        (value) =>
                            controller.studentData.value.motherOccupation =
                                value,
                        Icons.work_rounded,
                      ),
                      SizedBox(height: 16.h),
                      _buildTextField(
                        'Mother\'s Income',
                        'Enter annual income',
                        controller.studentData.value.motherIncome,
                        (value) =>
                            controller.studentData.value.motherIncome = value,
                        Icons.attach_money_rounded,
                      ),
                    ],
                  );
          },
        ),

        SizedBox(height: 24.h),

        // Guardian's Information
        _buildSectionHeader(
          'Guardian\'s Information',
          Icons.family_restroom_rounded,
        ),
        SizedBox(height: 16.h),

        LayoutBuilder(
          builder: (context, constraints) {
            return constraints.maxWidth > 600
                ? Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          'Guardian\'s Name',
                          'Enter guardian\'s name',
                          controller.studentData.value.guardianName,
                          (value) =>
                              controller.studentData.value.guardianName = value,
                          Icons.person_rounded,
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: _buildTextField(
                          'Guardian\'s Contact',
                          'Enter guardian\'s mobile',
                          controller.studentData.value.guardianContact,
                          (value) =>
                              controller.studentData.value.guardianContact =
                                  value,
                          Icons.phone_rounded,
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      _buildTextField(
                        'Guardian\'s Name',
                        'Enter guardian\'s name',
                        controller.studentData.value.guardianName,
                        (value) =>
                            controller.studentData.value.guardianName = value,
                        Icons.person_rounded,
                      ),
                      SizedBox(height: 16.h),
                      _buildTextField(
                        'Guardian\'s Contact',
                        'Enter guardian\'s mobile',
                        controller.studentData.value.guardianContact,
                        (value) =>
                            controller.studentData.value.guardianContact =
                                value,
                        Icons.phone_rounded,
                      ),
                    ],
                  );
          },
        ),

        SizedBox(height: 16.h),

        _buildTextField(
          'Guardian\'s Address',
          'Enter guardian\'s address',
          controller.studentData.value.guardianAddress,
          (value) => controller.studentData.value.guardianAddress = value,
          Icons.location_on_rounded,
        ),

        SizedBox(height: 24.h),

        // Current Address
        _buildSectionHeader('Current Address', Icons.home_rounded),
        SizedBox(height: 16.h),

        _buildAddressFields(
          controller,
          'Current',
          (street, city, state, pincode) =>
              controller.updateCurrentAddress(street, city, state, pincode),
        ),

        SizedBox(height: 16.h),

        // Same as current address checkbox
        Obx(
          () => CheckboxListTile(
            value: controller.studentData.value.sameAsCurrentAddress,
            onChanged: (value) =>
                controller.toggleSameAsCurrentAddress(value ?? false),
            title: Text(
              'Same as current address',
              style: MyTextTheme.mediumBCN.copyWith(
                color: AppColor.textPrimary,
              ),
            ),
            controlAffinity: ListTileControlAffinity.leading,
            contentPadding: EdgeInsets.zero,
          ),
        ),

        SizedBox(height: 16.h),

        // Permanent Address
        Obx(() {
          if (!controller.studentData.value.sameAsCurrentAddress) {
            return Column(
              children: [
                _buildSectionHeader(
                  'Permanent Address',
                  Icons.location_city_rounded,
                ),
                SizedBox(height: 16.h),
                _buildAddressFields(
                  controller,
                  'Permanent',
                  (street, city, state, pincode) => controller
                      .updatePermanentAddress(street, city, state, pincode),
                ),
              ],
            );
          }
          return const SizedBox.shrink();
        }),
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

  Widget _buildTextField(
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
        TextField(
          onChanged: onChanged,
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

  Widget _buildAddressFields(
    StudentRegistrationController controller,
    String prefix,
    Function(String, String, String, String) onChanged,
  ) {
    return Column(
      children: [
        _buildTextField(
          '$prefix Street',
          'Enter street address',
          prefix == 'Current'
              ? controller.studentData.value.currentStreet
              : controller.studentData.value.permanentStreet,
          (value) {
            if (prefix == 'Current') {
              onChanged(
                value,
                controller.studentData.value.currentCity,
                controller.studentData.value.currentState,
                controller.studentData.value.currentPincode,
              );
            } else {
              onChanged(
                value,
                controller.studentData.value.permanentCity,
                controller.studentData.value.permanentState,
                controller.studentData.value.permanentPincode,
              );
            }
          },
          Icons.streetview_rounded,
        ),

        SizedBox(height: 16.h),

        LayoutBuilder(
          builder: (context, constraints) {
            return constraints.maxWidth > 600
                ? Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          '$prefix City',
                          'Enter city',
                          prefix == 'Current'
                              ? controller.studentData.value.currentCity
                              : controller.studentData.value.permanentCity,
                          (value) {
                            if (prefix == 'Current') {
                              onChanged(
                                controller.studentData.value.currentStreet,
                                value,
                                controller.studentData.value.currentState,
                                controller.studentData.value.currentPincode,
                              );
                            } else {
                              onChanged(
                                controller.studentData.value.permanentStreet,
                                value,
                                controller.studentData.value.permanentState,
                                controller.studentData.value.permanentPincode,
                              );
                            }
                          },
                          Icons.location_city_rounded,
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: _buildTextField(
                          '$prefix State',
                          'Enter state',
                          prefix == 'Current'
                              ? controller.studentData.value.currentState
                              : controller.studentData.value.permanentState,
                          (value) {
                            if (prefix == 'Current') {
                              onChanged(
                                controller.studentData.value.currentStreet,
                                controller.studentData.value.currentCity,
                                value,
                                controller.studentData.value.currentPincode,
                              );
                            } else {
                              onChanged(
                                controller.studentData.value.permanentStreet,
                                controller.studentData.value.permanentCity,
                                value,
                                controller.studentData.value.permanentPincode,
                              );
                            }
                          },
                          Icons.map_rounded,
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      _buildTextField(
                        '$prefix City',
                        'Enter city',
                        prefix == 'Current'
                            ? controller.studentData.value.currentCity
                            : controller.studentData.value.permanentCity,
                        (value) {
                          if (prefix == 'Current') {
                            onChanged(
                              controller.studentData.value.currentStreet,
                              value,
                              controller.studentData.value.currentState,
                              controller.studentData.value.currentPincode,
                            );
                          } else {
                            onChanged(
                              controller.studentData.value.permanentStreet,
                              value,
                              controller.studentData.value.permanentState,
                              controller.studentData.value.permanentPincode,
                            );
                          }
                        },
                        Icons.location_city_rounded,
                      ),
                      SizedBox(height: 16.h),
                      _buildTextField(
                        '$prefix State',
                        'Enter state',
                        prefix == 'Current'
                            ? controller.studentData.value.currentState
                            : controller.studentData.value.permanentState,
                        (value) {
                          if (prefix == 'Current') {
                            onChanged(
                              controller.studentData.value.currentStreet,
                              controller.studentData.value.currentCity,
                              value,
                              controller.studentData.value.currentPincode,
                            );
                          } else {
                            onChanged(
                              controller.studentData.value.permanentStreet,
                              controller.studentData.value.permanentCity,
                              value,
                              controller.studentData.value.permanentPincode,
                            );
                          }
                        },
                        Icons.map_rounded,
                      ),
                    ],
                  );
          },
        ),

        SizedBox(height: 16.h),

        LayoutBuilder(
          builder: (context, constraints) {
            return constraints.maxWidth > 600
                ? Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          '$prefix Pincode',
                          'Enter pincode',
                          prefix == 'Current'
                              ? controller.studentData.value.currentPincode
                              : controller.studentData.value.permanentPincode,
                          (value) {
                            if (prefix == 'Current') {
                              onChanged(
                                controller.studentData.value.currentStreet,
                                controller.studentData.value.currentCity,
                                controller.studentData.value.currentState,
                                value,
                              );
                            } else {
                              onChanged(
                                controller.studentData.value.permanentStreet,
                                controller.studentData.value.permanentCity,
                                controller.studentData.value.permanentState,
                                value,
                              );
                            }
                          },
                          Icons.pin_drop_rounded,
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: _buildTextField(
                          '$prefix Country',
                          'Enter country',
                          prefix == 'Current'
                              ? controller.studentData.value.currentCountry
                              : controller.studentData.value.permanentCountry,
                          (value) {
                            if (prefix == 'Current') {
                              controller.studentData.value.currentCountry =
                                  value;
                            } else {
                              controller.studentData.value.permanentCountry =
                                  value;
                            }
                          },
                          Icons.public_rounded,
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      _buildTextField(
                        '$prefix Pincode',
                        'Enter pincode',
                        prefix == 'Current'
                            ? controller.studentData.value.currentPincode
                            : controller.studentData.value.permanentPincode,
                        (value) {
                          if (prefix == 'Current') {
                            onChanged(
                              controller.studentData.value.currentStreet,
                              controller.studentData.value.currentCity,
                              controller.studentData.value.currentState,
                              value,
                            );
                          } else {
                            onChanged(
                              controller.studentData.value.permanentStreet,
                              controller.studentData.value.permanentCity,
                              controller.studentData.value.permanentState,
                              value,
                            );
                          }
                        },
                        Icons.pin_drop_rounded,
                      ),
                      SizedBox(height: 16.h),
                      _buildTextField(
                        '$prefix Country',
                        'Enter country',
                        prefix == 'Current'
                            ? controller.studentData.value.currentCountry
                            : controller.studentData.value.permanentCountry,
                        (value) {
                          if (prefix == 'Current') {
                            controller.studentData.value.currentCountry = value;
                          } else {
                            controller.studentData.value.permanentCountry =
                                value;
                          }
                        },
                        Icons.public_rounded,
                      ),
                    ],
                  );
          },
        ),
      ],
    );
  }
}
