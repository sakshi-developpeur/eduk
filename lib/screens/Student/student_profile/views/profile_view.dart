import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/loading_widget.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/app_manager/no_data_found_widget.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../controllers/profile_controller.dart';
import '../widgets/profile_header.dart';
import '../widgets/personal_info_section.dart';
import '../widgets/contact_info_section.dart';
import '../widgets/family_info_section.dart';
import '../widgets/academic_info_section.dart';

class ProfileView extends BasePage<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppbar(title: 'Profile Details' ,),
      backgroundColor: AppColor.backgroundColor,
      body: Obx(() {
        if (controller.isLoading) {
          return LoadingWidget();
        }

        if (controller.studentProfile.value == null) {
          return NoDataFoundWidget();
        }

        return RefreshIndicator(
          onRefresh: () => controller.refreshProfile(),
          color: AppColor.primaryColor,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile Header
                ProfileHeader(
                  studentName: controller.getFullName(),
                  classSection: controller.getClassSectionInfo(),
                  rollNumber: controller.getRollNumber(),
                  studentCode: controller.getStudentCode(),
                  academicYear: controller.getAcademicYear(),
                ),

                SizedBox(height: 24.h),

                // Personal Information
                PersonalInfoSection(
                  dateOfBirth: controller.getFormattedDOB(),
                  bloodGroup: controller.getBloodGroup(),
                  gender:
                      controller.studentProfile.value?.gender ??
                      'Not available',
                  admissionDate: controller.getFormattedAdmissionDate(),
                ),

                SizedBox(height: 16.h),

                // Contact Information
                ContactInfoSection(
                  email: controller.getEmail(),
                  phone: controller.getContactInfo(),
                  address: controller.getAddress(),
                ),

                SizedBox(height: 16.h),

                // Family Information
                FamilyInfoSection(
                  fatherInfo: controller.getFatherInfo(),
                  motherInfo: controller.getMotherInfo(),
                  guardianInfo: controller.getGuardianInfo(),
                ),

                SizedBox(height: 16.h),

                // Academic Information
                AcademicInfoSection(
                  classSection: controller.getClassSectionInfo(),
                  rollNumber: controller.getRollNumber(),
                  studentCode: controller.getStudentCode(),
                  academicYear: controller.getAcademicYear(),
                  transportInfo: controller.getTransportInfo(),
                ),

                SizedBox(height: 24.h),
              ],
            ),
          ),
        );
      }),
    );
  }
}
