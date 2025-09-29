import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../controllers/student_registration_controller.dart';

class ReviewStep extends StatelessWidget {
  const ReviewStep({super.key});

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

              // Review sections
              _buildReviewSections(controller),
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
          'Review & Submit',
          style: MyTextTheme.largeBCB.copyWith(
            color: AppColor.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          'Please review all the information before submitting',
          style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textSecondary),
        ),
      ],
    );
  }

  Widget _buildReviewSections(StudentRegistrationController controller) {
    return Column(
      children: [
        // Personal Information
        _buildSectionCard('Personal Information', Icons.person_rounded, [
          _buildInfoRow(
            'Student Code',
            controller.studentData.value.studentCode,
          ),
          _buildInfoRow(
            'Admission Number',
            controller.studentData.value.admissionNumber,
          ),
          _buildInfoRow('Full Name', controller.studentData.value.fullName),
          _buildInfoRow('Gender', controller.studentData.value.gender),
          _buildInfoRow('Date of Birth', controller.studentData.value.dob),
          _buildInfoRow('Email', controller.studentData.value.email),
          _buildInfoRow('Mobile', controller.studentData.value.mobileNumber),
          _buildInfoRow(
            'Aadhar',
            controller.studentData.value.aadharNumber.isNotEmpty
                ? controller.studentData.value.aadharNumber
                : 'Not provided',
          ),
          _buildInfoRow(
            'Blood Group',
            controller.studentData.value.bloodGroup.isNotEmpty
                ? controller.studentData.value.bloodGroup
                : 'Not provided',
          ),
        ]),

        SizedBox(height: 16.h),

        // Academic Information
        _buildSectionCard('Academic Information', Icons.school_rounded, [
          _buildInfoRow(
            'Academic Year',
            controller.studentData.value.academicYear,
          ),
          _buildInfoRow('Class', controller.studentData.value.className),
          _buildInfoRow('Section', controller.studentData.value.sectionName),
          _buildInfoRow(
            'Stream',
            controller.studentData.value.group.isNotEmpty
                ? controller.studentData.value.group
                : 'Not selected',
          ),
          _buildInfoRow(
            'Roll Number',
            controller.studentData.value.rollNo.toString(),
          ),
          _buildInfoRow(
            'Previous School',
            controller.studentData.value.previousSchool.isNotEmpty
                ? controller.studentData.value.previousSchool
                : 'Not provided',
          ),
          _buildInfoRow(
            'Previous Grade',
            controller.studentData.value.previousGrade.isNotEmpty
                ? controller.studentData.value.previousGrade
                : 'Not provided',
          ),
        ]),

        SizedBox(height: 16.h),

        // Contact Information
        _buildSectionCard('Contact Information', Icons.contact_phone_rounded, [
          _buildInfoRow(
            'Father\'s Name',
            controller.studentData.value.fatherName,
          ),
          _buildInfoRow(
            'Father\'s Contact',
            controller.studentData.value.fatherContact,
          ),
          _buildInfoRow(
            'Father\'s Occupation',
            controller.studentData.value.fatherOccupation.isNotEmpty
                ? controller.studentData.value.fatherOccupation
                : 'Not provided',
          ),
          _buildInfoRow(
            'Mother\'s Name',
            controller.studentData.value.motherName,
          ),
          _buildInfoRow(
            'Mother\'s Contact',
            controller.studentData.value.motherContact,
          ),
          _buildInfoRow(
            'Mother\'s Occupation',
            controller.studentData.value.motherOccupation.isNotEmpty
                ? controller.studentData.value.motherOccupation
                : 'Not provided',
          ),
          _buildInfoRow(
            'Guardian\'s Name',
            controller.studentData.value.guardianName.isNotEmpty
                ? controller.studentData.value.guardianName
                : 'Not provided',
          ),
          _buildInfoRow(
            'Guardian\'s Contact',
            controller.studentData.value.guardianContact.isNotEmpty
                ? controller.studentData.value.guardianContact
                : 'Not provided',
          ),
        ]),

        SizedBox(height: 16.h),

        // Address Information
        _buildSectionCard('Address Information', Icons.location_on_rounded, [
          _buildInfoRow(
            'Current Address',
            controller.studentData.value.currentAddress,
          ),
          _buildInfoRow(
            'Permanent Address',
            controller.studentData.value.sameAsCurrentAddress
                ? 'Same as current address'
                : controller.studentData.value.permanentAddress,
          ),
        ]),

        SizedBox(height: 16.h),

        // Additional Information
        _buildSectionCard('Additional Information', Icons.info_rounded, [
          _buildInfoRow(
            'Transport Required',
            controller.studentData.value.transportRequired ? 'Yes' : 'No',
          ),
          if (controller.studentData.value.transportRequired)
            _buildInfoRow(
              'Transport Details',
              controller.studentData.value.transportDisplay,
            ),
          _buildInfoRow(
            'Hostel Required',
            controller.studentData.value.hostelRequired ? 'Yes' : 'No',
          ),
          if (controller.studentData.value.hostelRequired)
            _buildInfoRow(
              'Hostel Fees',
              '₹${controller.studentData.value.hostelFees.toStringAsFixed(0)}',
            ),
          _buildInfoRow(
            'Religion',
            controller.studentData.value.religion.isNotEmpty
                ? controller.studentData.value.religion
                : 'Not provided',
          ),
          _buildInfoRow(
            'Allergies',
            controller.studentData.value.allergicToSomething.isNotEmpty
                ? controller.studentData.value.allergicToSomething
                : 'None',
          ),
          _buildInfoRow(
            'Regular Medication',
            controller.studentData.value.anyMeditationRegularly.isNotEmpty
                ? controller.studentData.value.anyMeditationRegularly
                : 'None',
          ),
          _buildInfoRow(
            'Disabled',
            controller.studentData.value.disabled ? 'Yes' : 'No',
          ),
        ]),

        SizedBox(height: 24.h),

        // Terms and Conditions
        _buildTermsAndConditions(),

        SizedBox(height: 24.h),

        // Submit Button
        _buildSubmitButton(controller),
      ],
    );
  }

  Widget _buildSectionCard(String title, IconData icon, List<Widget> children) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColor.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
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
          ),
          SizedBox(height: 12.h),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120.w,
            child: Text(
              '$label:',
              style: MyTextTheme.smallBCB.copyWith(
                color: AppColor.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: MyTextTheme.smallBCN.copyWith(color: AppColor.textPrimary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTermsAndConditions() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColor.backgroundColor,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColor.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Terms and Conditions',
            style: MyTextTheme.mediumBCB.copyWith(
              color: AppColor.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'By submitting this form, you agree to the following:',
            style: MyTextTheme.smallBCN.copyWith(color: AppColor.textSecondary),
          ),
          SizedBox(height: 8.h),
          Text(
            '• All information provided is accurate and complete\n'
            '• The school reserves the right to verify all details\n'
            '• Admission is subject to approval by the school administration\n'
            '• Fees and other charges are as per school policy\n'
            '• The student will abide by school rules and regulations',
            style: MyTextTheme.smallBCN.copyWith(color: AppColor.textPrimary),
          ),
        ],
      ),
    );
  }

  Widget _buildSubmitButton(StudentRegistrationController controller) {
    return Obx(
      () => SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: controller.isFormValid.value
              ? controller.submitRegistration
              : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: controller.isFormValid.value
                ? AppColor.primaryColor
                : AppColor.borderColor,
            foregroundColor: controller.isFormValid.value
                ? Colors.white
                : AppColor.textSecondary,
            padding: EdgeInsets.symmetric(vertical: 16.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.check_circle_rounded, size: 20.sp),
              SizedBox(width: 8.w),
              Text(
                'Submit Registration',
                style: MyTextTheme.mediumBCB.copyWith(
                  color: controller.isFormValid.value
                      ? Colors.white
                      : AppColor.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
