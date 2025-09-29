import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/data_modal/student_registration_models.dart';
import '../controllers/section_management_controller.dart';
import '../widgets/add_edit_section_dialog.dart';
import '../widgets/delete_confirmation_dialog.dart';

class SectionManagementView extends BasePage<SectionManagementController> {
  const SectionManagementView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: MyAppbar(
        title: 'All Sections',
        // subTitle: 'Manage your academic sections',
        action: [
          Container(
            margin: EdgeInsets.only(right: 16.w),
            child: IconButton(
              onPressed: controller.refreshSections,
              icon: Container(
                padding: EdgeInsets.all(10.w),
                decoration: BoxDecoration(
                  color: AppColor.primaryColor,
                  borderRadius: BorderRadius.circular(12.r),
                  boxShadow: [
                    BoxShadow(
                      color: AppColor.primaryColor.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.refresh_rounded,
                  color: Colors.white,
                  size: 20.w,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading) {
          return _buildLoadingState();
        }

        return RefreshIndicator(
          onRefresh: controller.refreshSections,
          color: AppColor.primaryColor,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                // Search Section
                _buildSearchSection(),
                
                // Sections List
                _buildSectionsList(),
                
                // Bottom Spacing
                SizedBox(height: 100.h),
              ],
            ),
          ),
        );
      }),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: CircularProgressIndicator(
              color: AppColor.primaryColor,
              strokeWidth: 3,
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            'Loading sections...',
            style: MyTextTheme.mediumBCN.copyWith(
              color: const Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchSection() {
    return Container(
      margin: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Search Sections',
                style: MyTextTheme.mediumBCB.copyWith(
                  fontSize: 16.sp,
                  color: const Color(0xFF1E293B),
                ),
              ),
              if (controller.searchQuery.value.isNotEmpty)
                TextButton(
                  onPressed: controller.clearSearch,
                  child: Text(
                    'Clear',
                    style: MyTextTheme.smallBCB.copyWith(
                      color: AppColor.primaryColor,
                    ),
                  ),
                ),
            ],
          ),
          SizedBox(height: 12.h),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: TextField(
              onChanged: (value) => controller.searchQuery.value = value,
              decoration: InputDecoration(
                hintText: 'Search by section name or class...',
                hintStyle: MyTextTheme.mediumBCN.copyWith(
                  color: const Color(0xFF94A3B8),
                ),
                prefixIcon: Container(
                  margin: EdgeInsets.all(12.w),
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(
                    Icons.search_rounded,
                    color: const Color(0xFF64748B),
                    size: 20.w,
                  ),
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 20.w,
                  vertical: 16.h,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }



  Widget _buildSectionsList() {
    return Container(
      margin: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Sections List',
                style: MyTextTheme.mediumBCB.copyWith(
                  fontSize: 18.sp,
                  color: const Color(0xFF1E293B),
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  '${controller.filteredSections.length} sections',
                  style: MyTextTheme.smallBCN.copyWith(
                    color: const Color(0xFF64748B),
                    fontSize: 12.sp,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          if (controller.filteredSections.isEmpty)
            _buildEmptyState()
          else
            ...controller.filteredSections.asMap().entries.map((entry) {
              final index = entry.key;
              final sectionModel = entry.value;
              return _buildSectionCard(sectionModel, index + 1);
            }).toList(),
        ],
      ),
    );
  }

  Widget _buildSectionCard(SectionModel sectionModel, int serialNumber) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: const Color(0xFFE2E8F0),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Serial Number
              Container(
                width: 36.w,
                height: 36.w,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF10B981).withOpacity(0.1),
                      const Color(0xFF059669).withOpacity(0.1),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: const Color(0xFF10B981).withOpacity(0.2),
                    width: 1,
                  ),
                ),
                child: Center(
                  child: Text(
                    serialNumber.toString(),
                    style: MyTextTheme.smallBCB.copyWith(
                      color: const Color(0xFF10B981),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 16.w),
              // Section Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${sectionModel.className} - ${sectionModel.sectionName}',
                      style: MyTextTheme.mediumBCB.copyWith(
                        fontSize: 16.sp,
                        color: const Color(0xFF1E293B),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Section ID: ${sectionModel.sectionId}',
                      style: MyTextTheme.smallBCN.copyWith(
                        color: const Color(0xFF64748B),
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          // Action Buttons
          Row(
            children: [
              Expanded(
                child: _buildActionButton(
                  'Edit',
                  Icons.edit_rounded,
                  const Color(0xFF3B82F6),
                  () => _showEditSectionDialog(sectionModel),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: _buildActionButton(
                  'Delete',
                  Icons.delete_rounded,
                  const Color(0xFFEF4444),
                  () => _showDeleteConfirmationDialog(sectionModel),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(String label, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 14.h),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              color.withOpacity(0.1),
              color.withOpacity(0.05),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: color.withOpacity(0.3),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: color,
              size: 18.w,
            ),
            SizedBox(width: 8.w),
            Text(
              label,
              style: MyTextTheme.smallBCB.copyWith(
                color: color,
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 40.h),
      padding: EdgeInsets.all(40.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(24.w),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.view_week_rounded,
              size: 48.w,
              color: const Color(0xFF64748B),
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            'No sections found',
            style: MyTextTheme.largeBCB.copyWith(
              fontSize: 20.sp,
              color: const Color(0xFF1E293B),
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Start by adding your first section to organize your academic structure',
            style: MyTextTheme.mediumBCN.copyWith(
              color: const Color(0xFF64748B),
              fontSize: 14.sp,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 24.h),
          ElevatedButton.icon(
            onPressed: () => _showAddSectionDialog(),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.primaryColor,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              elevation: 0,
            ),
            icon: Icon(Icons.add_rounded, size: 18.w),
            label: Text(
              'Add First Section',
              style: MyTextTheme.mediumBCB.copyWith(
                color: Colors.white,
                fontSize: 14.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingActionButton() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColor.primaryColor.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: FloatingActionButton.extended(
        onPressed: () => _showAddSectionDialog(),
        backgroundColor: AppColor.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        icon: Icon(Icons.add_rounded, size: 20.w),
        label: Text(
          'Add Section',
          style: MyTextTheme.mediumBCB.copyWith(
            color: Colors.white,
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  void _showAddSectionDialog() {
    Get.dialog(
      AddEditSectionDialog(
        onSave: (classId, sectionName) => controller.addSection(classId, sectionName),
        title: 'Add New Section',
        classes: controller.classes,
      ),
    );
  }

  void _showEditSectionDialog(SectionModel sectionModel) {
    Get.dialog(
      AddEditSectionDialog(
        onSave: (classId, sectionName) => controller.updateSection(sectionModel, classId, sectionName),
        title: 'Edit Section',
        classes: controller.classes,
        initialClassId: sectionModel.classId,
        initialSectionName: sectionModel.sectionName,
      ),
    );
  }

  void _showDeleteConfirmationDialog(SectionModel sectionModel) {
    Get.dialog(
      DeleteConfirmationDialog(
        title: 'Delete Section',
        message: 'Are you sure you want to delete "${sectionModel.className} - ${sectionModel.sectionName}"?',
        onConfirm: () {
          Get.back();
          controller.deleteSection(sectionModel);
        },
      ),
    );
  }
}

