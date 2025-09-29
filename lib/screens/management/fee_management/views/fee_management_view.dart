import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/data_modal/fee_model.dart';
import 'package:venture_edu_pro/data_modal/student_registration_models.dart';
import 'package:venture_edu_pro/data_modal/stream_model.dart' as stream_model;
import 'package:venture_edu_pro/screens/management/fee_management/controllers/fee_management_controller.dart';
import 'package:venture_edu_pro/screens/management/fee_management/widgets/add_edit_fee_dialog.dart';
import 'package:venture_edu_pro/screens/management/fee_management/widgets/delete_confirmation_dialog.dart';

class FeeManagementView extends StatelessWidget {
  const FeeManagementView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FeeManagementController());

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: MyAppbar(
        title: 'Fee Management',
        action: [
          Container(
            margin: EdgeInsets.only(right: 16.w),
            child: IconButton(
              onPressed: () => controller.loadFees(),
              icon: const Icon(Icons.refresh_rounded),
              tooltip: 'Refresh',
            ),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.fees.isEmpty) {
          return _buildLoadingState();
        }

        return RefreshIndicator(
          onRefresh: controller.loadFees,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                // Search Section
                _buildSearchSection(controller),
                
                // Fees List
                _buildFeesList(controller),
                
                // Bottom Spacing
                SizedBox(height: 100.h),
              ],
            ),
          ),
        );
      }),
      floatingActionButton: _buildFloatingActionButton(controller),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(AppColor.primaryColor),
          ),
          SizedBox(height: 16.h),
          Text(
            'Loading fees...',
            style: MyTextTheme.mediumBCN.copyWith(
              color: const Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchSection(FeeManagementController controller) {
    return Container(
      margin: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0),
      padding: EdgeInsets.all(20.w),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Search Fees',
            style: MyTextTheme.mediumBCB.copyWith(
              fontSize: 16.sp,
              color: const Color(0xFF1F2937),
            ),
          ),
          SizedBox(height: 12.h),
          TextField(
            onChanged: (value) => controller.searchQuery.value = value,
            decoration: InputDecoration(
              hintText: 'Search by class, stream, or fee amount...',
              hintStyle: MyTextTheme.smallBCN.copyWith(
                color: const Color(0xFF9CA3AF),
              ),
              prefixIcon: Icon(
                Icons.search_rounded,
                color: const Color(0xFF9CA3AF),
                size: 20.w,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: const BorderSide(
                  color: Color(0xFFE5E7EB),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: const BorderSide(
                  color: Color(0xFFE5E7EB),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(
                  color: AppColor.primaryColor,
                  width: 2,
                ),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 12.h,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeesList(FeeManagementController controller) {
    final filteredFees = controller.filteredFees;

    if (filteredFees.isEmpty) {
      return _buildEmptyState();
    }

    return Container(
      margin: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'All Fees (${filteredFees.length})',
            style: MyTextTheme.mediumBCB.copyWith(
              fontSize: 18.sp,
              color: const Color(0xFF1F2937),
            ),
          ),
          SizedBox(height: 16.h),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredFees.length,
            itemBuilder: (context, index) {
              final fee = filteredFees[index];
              return _buildFeeCard(controller, fee, index + 1);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFeeCard(FeeManagementController controller, FeeModel feeModel, int serialNumber) {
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
              // Fee Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.school_rounded,
                          color: const Color(0xFF3B82F6),
                          size: 16.w,
                        ),
                        SizedBox(width: 6.w),
                        Text(
                          'Class: ${_getClassName(feeModel.classId, controller.classes)}',
                          style: MyTextTheme.mediumBCB.copyWith(
                            fontSize: 14.sp,
                            color: const Color(0xFF374151),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Icon(
                          Icons.stream_rounded,
                          color: const Color(0xFF8B5CF6),
                          size: 16.w,
                        ),
                        SizedBox(width: 6.w),
                        Text(
                          'Stream: ${_getStreamName(feeModel.streamId, controller.streams)}',
                          style: MyTextTheme.smallBCN.copyWith(
                            fontSize: 12.sp,
                            color: const Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Tuition Fee',
                                style: MyTextTheme.smallBCN.copyWith(
                                  fontSize: 11.sp,
                                  color: const Color(0xFF64748B),
                                ),
                              ),
                              Text(
                                '₹${feeModel.tuitionFee.toStringAsFixed(0)}',
                                style: MyTextTheme.mediumBCB.copyWith(
                                  fontSize: 14.sp,
                                  color: const Color(0xFF059669),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Exam Fee',
                                style: MyTextTheme.smallBCN.copyWith(
                                  fontSize: 11.sp,
                                  color: const Color(0xFF64748B),
                                ),
                              ),
                              Text(
                                '₹${feeModel.examFee.toStringAsFixed(0)}',
                                style: MyTextTheme.mediumBCB.copyWith(
                                  fontSize: 14.sp,
                                  color: const Color(0xFFDC2626),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Total Fee',
                                style: MyTextTheme.smallBCN.copyWith(
                                  fontSize: 11.sp,
                                  color: const Color(0xFF64748B),
                                ),
                              ),
                              Text(
                                '₹${feeModel.totalFee.toStringAsFixed(0)}',
                                style: MyTextTheme.mediumBCB.copyWith(
                                  fontSize: 16.sp,
                                  color: const Color(0xFF1F2937),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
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
                  () => _showEditFeeDialog(controller, feeModel),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: _buildActionButton(
                  'Delete',
                  Icons.delete_rounded,
                  const Color(0xFFEF4444),
                  () => _showDeleteConfirmationDialog(controller, feeModel),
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
      child: Column(
        children: [
          Container(
            width: 80.w,
            height: 80.w,
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(40.r),
            ),
            child: Icon(
              Icons.receipt_long_rounded,
              size: 40.w,
              color: const Color(0xFF9CA3AF),
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            'No Fees Found',
            style: MyTextTheme.largeBCB.copyWith(
              fontSize: 18.sp,
              color: const Color(0xFF374151),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Start by adding your first fee structure',
            style: MyTextTheme.mediumBCN.copyWith(
              fontSize: 14.sp,
              color: const Color(0xFF6B7280),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingActionButton(FeeManagementController controller) {
    return Container(
      margin: EdgeInsets.only(right: 20.w, bottom: 20.h),
      child: FloatingActionButton.extended(
        onPressed: () => _showAddFeeDialog(controller),
        backgroundColor: AppColor.primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: Text(
          'Add Fee',
          style: MyTextTheme.mediumBCB.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  void _showAddFeeDialog(FeeManagementController controller) {
    Get.dialog(
      AddEditFeeDialog(
        onSave: (classId, streamId, tuitionFee, examFee) => 
            controller.addFee(classId, streamId, tuitionFee, examFee),
        title: 'Add New Fee',
        classes: controller.classes,
        streams: controller.streams,
      ),
    );
  }

  void _showEditFeeDialog(FeeManagementController controller, FeeModel feeModel) {
    Get.dialog(
      AddEditFeeDialog(
        onSave: (classId, streamId, tuitionFee, examFee) => 
            controller.updateFee(feeModel, classId, streamId, tuitionFee, examFee),
        title: 'Edit Fee',
        classes: controller.classes,
        streams: controller.streams,
        initialClassId: feeModel.classId,
        initialStreamId: feeModel.streamId,
        initialTuitionFee: feeModel.tuitionFee,
        initialExamFee: feeModel.examFee,
      ),
    );
  }

  void _showDeleteConfirmationDialog(FeeManagementController controller, FeeModel feeModel) {
    Get.dialog(
      DeleteConfirmationDialog(
        title: 'Delete Fee',
        message: 'Are you sure you want to delete this fee structure?',
        onConfirm: () => controller.deleteFee(feeModel),
      ),
    );
  }

  String _getClassName(int classId, List<ClassModel> classes) {
    try {
      final classModel = classes.firstWhere((c) => c.classId == classId);
      return classModel.className;
    } catch (e) {
      return 'N/A';
    }
  }

  String _getStreamName(int streamId, List<stream_model.StreamModel> streams) {
    try {
      final streamModel = streams.firstWhere((s) => s.streamId == streamId);
      return streamModel.streamName;
    } catch (e) {
      return 'N/A';
    }
  }
}
