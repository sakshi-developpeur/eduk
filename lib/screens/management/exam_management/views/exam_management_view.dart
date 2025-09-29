import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/data_modal/exam_model.dart';
import 'package:venture_edu_pro/screens/management/exam_management/controllers/exam_management_controller.dart';
import 'package:venture_edu_pro/screens/management/exam_management/widgets/add_edit_exam_dialog.dart';
import 'package:venture_edu_pro/screens/management/exam_management/widgets/delete_confirmation_dialog.dart';

class ExamManagementView extends StatelessWidget {
  const ExamManagementView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ExamManagementController>(
      builder: (controller) => Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: MyAppbar(
          title: 'Exam Management',
          action: [
            IconButton(
              onPressed: () => controller.refreshExams(),
              icon: const Icon(Icons.refresh_rounded),
              color: AppColor.primaryColor,
            ),
          ],
        ),
        body: Obx(() {
          if (controller.isLoading) {
            return _buildLoadingState();
          }

          return RefreshIndicator(
            onRefresh: controller.refreshExams,
            color: AppColor.primaryColor,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  // Search Section
                  _buildSearchSection(controller),
                  
                  // Exam List
                  _buildExamList(controller),
                  
                  // Bottom Spacing
                  SizedBox(height: 100.h),
                ],
              ),
            ),
          );
        }),
        floatingActionButton: _buildFloatingActionButton(controller),
      ),
    );
  }

  Widget _buildSearchSection(ExamManagementController controller) {
    return Container(
      margin: EdgeInsets.all(16.w),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              onChanged: (value) => controller.searchQuery.value = value,
              decoration: InputDecoration(
                hintText: 'Search exams...',
                hintStyle: MyTextTheme.mediumBCN.copyWith(
                  fontSize: 14.sp,
                  color: const Color(0xFF94A3B8),
                ),
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: Color(0xFF94A3B8),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  borderSide: const BorderSide(color: AppColor.primaryColor),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 12.h,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120.w,
            height: 120.w,
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(60.r),
            ),
            child: Icon(
              Icons.quiz_rounded,
              size: 60.w,
              color: const Color(0xFF94A3B8),
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            'No Exams Found',
            style: MyTextTheme.largeBCB.copyWith(
              fontSize: 18.sp,
              color: const Color(0xFF1E293B),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Add your first exam to get started',
            style: MyTextTheme.mediumBCN.copyWith(
              fontSize: 14.sp,
              color: const Color(0xFF64748B),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildExamList(ExamManagementController controller) {
    if (controller.filteredExams.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      itemCount: controller.filteredExams.length,
      itemBuilder: (context, index) {
        final exam = controller.filteredExams[index];
        return _buildExamCard(controller, exam, index + 1);
      },
    );
  }

  Widget _buildExamCard(ExamManagementController controller, ExamModel exam, int serialNumber) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 32.w,
            height: 32.w,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF3B82F6), Color(0xFF1D4ED8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Center(
              child: Text(
                serialNumber.toString(),
                style: MyTextTheme.mediumBCB.copyWith(
                  fontSize: 14.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  exam.examType,
                  style: MyTextTheme.mediumBCB.copyWith(
                    fontSize: 16.sp,
                    color: const Color(0xFF1E293B),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Icon(
                      Icons.quiz_rounded,
                      color: const Color(0xFF3B82F6),
                      size: 16.w,
                    ),
                    SizedBox(width: 6.w),
                    Text(
                      'Exam Type',
                      style: MyTextTheme.mediumBCB.copyWith(
                        fontSize: 14.sp,
                        color: const Color(0xFF059669),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          _buildActionButtons(controller, exam),
        ],
      ),
    );
  }

  Widget _buildActionButtons(ExamManagementController controller, ExamModel exam) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 36.w,
          height: 36.w,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF10B981), Color(0xFF059669)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(8.r),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF10B981).withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            onPressed: () => _showEditExamDialog(controller, exam),
            icon: const Icon(Icons.edit_rounded, color: Colors.white, size: 18),
            padding: EdgeInsets.zero,
          ),
        ),
        SizedBox(width: 8.w),
        Container(
          width: 36.w,
          height: 36.w,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(8.r),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFEF4444).withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            onPressed: () => _showDeleteConfirmationDialog(controller, exam),
            icon: const Icon(Icons.delete_rounded, color: Colors.white, size: 18),
            padding: EdgeInsets.zero,
          ),
        ),
      ],
    );
  }

  Widget _buildFloatingActionButton(ExamManagementController controller) {
    return Container(
      margin: EdgeInsets.only(right: 20.w, bottom: 20.h),
      child: FloatingActionButton.extended(
        onPressed: () => _showAddExamDialog(controller),
        backgroundColor: AppColor.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: Text(
          'Add Exam',
          style: MyTextTheme.mediumBCB.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  void _showAddExamDialog(ExamManagementController controller) {
    Get.dialog(
      AddEditExamDialog(
        onSave: (examType) => controller.addExam(examType),
      ),
    );
  }

  void _showEditExamDialog(ExamManagementController controller, ExamModel exam) {
    Get.dialog(
      AddEditExamDialog(
        onSave: (examType) => controller.updateExam(exam, examType),
        isEdit: true,
        initialExamType: exam.examType,
      ),
    );
  }

  void _showDeleteConfirmationDialog(ExamManagementController controller, ExamModel exam) {
    Get.dialog(
      DeleteConfirmationDialog(
        title: 'Delete Exam',
        message: 'Are you sure you want to delete this exam?',
        onConfirm: () => controller.deleteExam(exam),
      ),
    );
  }
}


