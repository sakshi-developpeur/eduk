import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/loading_widget.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/app_manager/no_data_found_widget.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../controllers/teacher_profile_controller.dart';

class TeacherProfileView extends BasePage<TeacherProfileController> {
  const TeacherProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: MyAppbar(title: 'Teacher Profile'),
      body: Obx(() {
        if (controller.isLoading) return LoadingWidget();
        if (controller.teacher.value == null) return NoDataFoundWidget();

        return RefreshIndicator(
          onRefresh: () => controller.refreshProfile(),
          color: AppColor.primaryColor,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                Spacing.h(20),
                _buildBasicInfoCard(),
                Spacing.h(16),
                _buildPersonalCard(),
                Spacing.h(16),
                _buildBankSalaryCard(),
                Spacing.h(24),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 36.w,
            backgroundColor: AppColor.primaryColor,
            child: Text(
              controller.teacher.value!.firstName!.isNotEmpty
                  ? controller.teacher.value!.firstName![0]
                  : 'T',
              style: MyTextTheme.largeBCB.copyWith(
                color: Colors.white,
                fontSize: 36.w,
              ),
            ),
          ),
          Spacing.w(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  controller.getFullName(),
                  style: MyTextTheme.largeBCB.copyWith(
                    color: AppColor.textPrimary,
                  ),
                ),
                Spacing.h(6),
                Text(
                  controller.getClassSection(),
                  style: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textSecondary,
                  ),
                ),
                Spacing.h(6),
                Row(
                  children: [
                    Icon(
                      Icons.email,
                      size: 16.w,
                      color: AppColor.textSecondary,
                    ),
                    Spacing.w(6),
                    Text(
                      controller.getEmail(),
                      style: MyTextTheme.smallBCN.copyWith(
                        color: AppColor.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBasicInfoCard() {
    final t = controller.teacher.value!;
    return Container(
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Basic Information',
            style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
          ),
          Spacing.h(12),
          _infoRow('Teacher Code', t.teacherCode ?? '-'),
          _infoRow('Gender', t.gender ?? '-'),
          _infoRow('DOB', controller.getDob()),
          _infoRow('Contact', controller.getContact()),
        ],
      ),
    );
  }

  Widget _buildPersonalCard() {
    final t = controller.teacher.value!;
    return Container(
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Personal & Academic',
            style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
          ),
          Spacing.h(12),
          _infoRow('Highest Degree', t.highestDegree ?? '-'),
          _infoRow('Specialization', t.specialization ?? '-'),
          _infoRow('Experience', t.teachingExperience ?? '-'),
          _infoRow('Major Subject', t.majorSubject ?? '-'),
          _infoRow('Minor Subject', t.minorSubject ?? '-'),
        ],
      ),
    );
  }

  Widget _buildBankSalaryCard() {
    final t = controller.teacher.value!;
    return Container(
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Salary & Bank',
            style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
          ),
          Spacing.h(12),
          _infoRow(
            'Basic Salary',
            t.basicSalary != null
                ? '₹${t.basicSalary!.toStringAsFixed(0)}'
                : '-',
          ),
          _infoRow(
            'Allowance',
            t.allowance != null ? '₹${t.allowance!.toStringAsFixed(0)}' : '-',
          ),
          _infoRow('Bank', t.bankName ?? '-'),
          _infoRow('Account No', t.accountNumber?.toString() ?? '-'),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: MyTextTheme.smallBCN.copyWith(
                color: AppColor.textSecondary,
              ),
            ),
          ),
          Text(
            value,
            style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
          ),
        ],
      ),
    );
  }
}
