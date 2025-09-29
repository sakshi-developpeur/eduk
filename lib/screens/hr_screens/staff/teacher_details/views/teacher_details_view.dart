import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/app_manager/no_data_found_widget.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/core/routes/app_routes.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/loading_widget.dart';
import '../controllers/teacher_details_controller.dart';
import '../widgets/teacher_details_header.dart';
import '../widgets/teacher_info_section.dart';
import '../widgets/teacher_contact_section.dart';
import '../widgets/teacher_education_section.dart';
import '../widgets/teacher_work_section.dart';
import '../widgets/teacher_salary_section.dart';
import '../widgets/teacher_health_section.dart';
import '../widgets/teacher_personal_section.dart';
import '../widgets/teacher_bank_section.dart';

class TeacherDetailsView extends BasePage<TeacherDetailsController> {
  const TeacherDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      floatingActionButton: FloatingActionButton(
        tooltip: 'Upload Documents',
        onPressed: () {
          Get.toNamed(
            AppRoutes.teacherDocumentUpload,
            arguments: {'teacherId': controller.teacher.value?.teacherId},
          );
        },
        child: Icon(Icons.file_upload),
      ),
      appBar: MyAppbar(
        title: 'Teacher Details',
        action: [
          IconButton(
            icon: Icon(
              Icons.refresh_rounded,
              color: AppColor.surfaceColor,
              size: 20.sp,
            ),
            onPressed: () => controller.refreshTeacherData(),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading) {
          return const Center(child: LoadingWidget());
        }

        if (controller.teacher.value == null) {
          return const NoDataFoundWidget();
        }
        return SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Teacher Header
              TeacherDetailsHeader(
                teacher: controller.teacher.value!,
                fullName: controller.getFullName(),
                contactInfo: controller.getContactInfo(),
                classSection: controller.getClassSection(),
              ),

              Spacing.h(24),

              // Basic Information
              TeacherInfoSection(
                teacher: controller.teacher.value!,
                statusInfo: controller.getStatusInfo(),
                experienceInfo: controller.getExperienceInfo(),
              ),

              Spacing.h(20),

              // Contact Information
              TeacherContactSection(contactInfo: controller.getContactInfo()),

              Spacing.h(20),

              // Education Information
              TeacherEducationSection(
                specializationInfo: controller.getSpecializationInfo(),
                subjectsInfo: controller.getSubjectsInfo(),
                skillsInfo: controller.getSkillsInfo(),
              ),

              Spacing.h(20),

              // Work Information
              TeacherWorkSection(
                classSection: controller.getClassSection(),
                experienceInfo: controller.getExperienceInfo(),
              ),

              Spacing.h(20),

              // Salary Information
              TeacherSalarySection(salaryInfo: controller.getSalaryInfo()),

              Spacing.h(20),

              // Health Information
              TeacherHealthSection(healthInfo: controller.getHealthInfo()),

              Spacing.h(20),

              // Personal Information
              TeacherPersonalSection(
                personalInfo: controller.getPersonalInfo(),
                familyInfo: controller.getFamilyInfo(),
              ),

              Spacing.h(20),

              // Bank Information
              TeacherBankSection(bankInfo: controller.getBankInfo()),

              Spacing.h(24),
            ],
          ),
        );
      }),
    );
  }
}
