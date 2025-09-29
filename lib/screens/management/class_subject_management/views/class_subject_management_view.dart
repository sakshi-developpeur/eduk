import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/data_modal/class_subject_model.dart';
import 'package:venture_edu_pro/data_modal/stream_model.dart' as stream_model;
import 'package:venture_edu_pro/screens/management/class_subject_management/controllers/class_subject_management_controller.dart';
import 'package:venture_edu_pro/screens/management/class_subject_management/widgets/add_edit_class_subject_dialog.dart';
import 'package:venture_edu_pro/screens/management/class_subject_management/widgets/delete_confirmation_dialog.dart';

class ClassSubjectManagementView extends StatelessWidget {
  const ClassSubjectManagementView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ClassSubjectManagementController>(
      builder: (controller) => Scaffold(
        backgroundColor: const Color(0xFFF8FAFC),
        appBar: MyAppbar(
          title: 'Class Subject Management',
          action: [
            IconButton(
              onPressed: () => controller.refreshClassSubjects(),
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
            onRefresh: controller.refreshClassSubjects,
            color: AppColor.primaryColor,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  // Search Section
                  _buildSearchSection(controller),
                  
                  // Class Subject List
                  _buildClassSubjectList(controller),
                  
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

  Widget _buildSearchSection(ClassSubjectManagementController controller) {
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
                hintText: 'Search class subjects...',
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
              Icons.subject_rounded,
              size: 60.w,
              color: const Color(0xFF94A3B8),
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            'No Class Subjects Found',
            style: MyTextTheme.largeBCB.copyWith(
              fontSize: 18.sp,
              color: const Color(0xFF1E293B),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Add your first class subject to get started',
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

  Widget _buildClassSubjectList(ClassSubjectManagementController controller) {
    if (controller.filteredClassSubjects.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      itemCount: controller.filteredClassSubjects.length,
      itemBuilder: (context, index) {
        final classSubject = controller.filteredClassSubjects[index];
        return _buildClassSubjectCard(controller, classSubject, index + 1);
      },
    );
  }

  Widget _buildClassSubjectCard(ClassSubjectManagementController controller, ClassSubjectModel classSubject, int serialNumber) {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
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
                      'Class: ${classSubject.className}',
                      style: MyTextTheme.mediumBCB.copyWith(
                        fontSize: 16.sp,
                        color: const Color(0xFF1E293B),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Stream: ${classSubject.streamName}',
                      style: MyTextTheme.mediumBCB.copyWith(
                        fontSize: 14.sp,
                        color: const Color(0xFF059669),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              _buildActionButtons(controller, classSubject),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            children: [
              Icon(
                Icons.book_rounded,
                color: const Color(0xFF3B82F6),
                size: 16.w,
              ),
              SizedBox(width: 6.w),
              Text(
                'Subjects (${classSubject.subjectName.length}):',
                style: MyTextTheme.mediumBCB.copyWith(
                  fontSize: 14.sp,
                  color: const Color(0xFF374151),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: classSubject.subjectName.map((subject) {
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: AppColor.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: AppColor.primaryColor.withOpacity(0.3)),
                ),
                child: Text(
                  subject,
                  style: MyTextTheme.smallBCB.copyWith(
                    fontSize: 12.sp,
                    color: AppColor.primaryColor,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(ClassSubjectManagementController controller, ClassSubjectModel classSubject) {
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
            onPressed: () => _showEditClassSubjectDialog(controller, classSubject),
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
            onPressed: () => _showDeleteConfirmationDialog(controller, classSubject),
            icon: const Icon(Icons.delete_rounded, color: Colors.white, size: 18),
            padding: EdgeInsets.zero,
          ),
        ),
      ],
    );
  }

  Widget _buildFloatingActionButton(ClassSubjectManagementController controller) {
    return Container(
      margin: EdgeInsets.only(right: 20.w, bottom: 20.h),
      child: FloatingActionButton.extended(
        onPressed: () => _showAddClassSubjectDialog(controller),
        backgroundColor: AppColor.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: Text(
          'Add Class Subject',
          style: MyTextTheme.mediumBCB.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  void _showAddClassSubjectDialog(ClassSubjectManagementController controller) {
    Get.dialog(
      AddEditClassSubjectDialog(
        onSave: (classId, streamId, subjectIds, className, streamName, subjectNames) => 
            controller.addClassSubject(classId, streamId, subjectIds, className, streamName, subjectNames),
        classes: controller.classes,
        streams: controller.streams.cast<stream_model.StreamModel>(),
        subjects: controller.subjects,
      ),
    );
  }

  void _showEditClassSubjectDialog(ClassSubjectManagementController controller, ClassSubjectModel classSubject) {
    Get.dialog(
      AddEditClassSubjectDialog(
        onSave: (classId, streamId, subjectIds, className, streamName, subjectNames) => 
            controller.updateClassSubject(classSubject, classId, streamId, subjectIds, className, streamName, subjectNames),
        classes: controller.classes,
        streams: controller.streams.cast<stream_model.StreamModel>(),
        subjects: controller.subjects,
        isEdit: true,
        initialClassId: classSubject.classId,
        initialStreamId: classSubject.streamId,
        initialSubjectIds: classSubject.subjectId,
        initialClassName: classSubject.className,
        initialStreamName: classSubject.streamName,
        initialSubjectNames: classSubject.subjectName,
      ),
    );
  }

  void _showDeleteConfirmationDialog(ClassSubjectManagementController controller, ClassSubjectModel classSubject) {
    Get.dialog(
      DeleteConfirmationDialog(
        title: 'Delete Class Subject',
        message: 'Are you sure you want to delete this class subject?',
        onConfirm: () => controller.deleteClassSubject(classSubject),
      ),
    );
  }
}
