import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';

class AddEditLeaveDialog extends StatefulWidget {
  final Function(String, int, int) onSave;
  final bool isEdit;
  final String? initialLeaveType;
  final int? initialNoOfDays;
  final int? initialMonthlyPaidLeave;

  const AddEditLeaveDialog({
    super.key,
    required this.onSave,
    this.isEdit = false,
    this.initialLeaveType,
    this.initialNoOfDays,
    this.initialMonthlyPaidLeave,
  });

  @override
  State<AddEditLeaveDialog> createState() => _AddEditLeaveDialogState();
}

class _AddEditLeaveDialogState extends State<AddEditLeaveDialog> {
  final _formKey = GlobalKey<FormState>();
  final _leaveTypeController = TextEditingController();
  final _noOfDaysController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.isEdit) {
      _leaveTypeController.text = widget.initialLeaveType ?? '';
      _noOfDaysController.text = widget.initialNoOfDays?.toString() ?? '';
    }
  }

  @override
  void dispose() {
    _leaveTypeController.dispose();
    _noOfDaysController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.7,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(),
            Flexible(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(20.w),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLeaveTypeField(),
                      SizedBox(height: 16.h),
                      _buildNoOfDaysField(),
                    ],
                  ),
                ),
              ),
            ),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColor.primaryColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.event_busy_rounded,
            color: Colors.white,
            size: 24.w,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              widget.isEdit ? 'Edit Leave Type' : 'Add Leave Type',
              style: MyTextTheme.largeBCB.copyWith(
                fontSize: 18.sp,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(Icons.close_rounded, color: Colors.white),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  Widget _buildLeaveTypeField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Leave Type Name *',
          style: MyTextTheme.mediumBCB.copyWith(
            fontSize: 14.sp,
            color: const Color(0xFF374151),
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: _leaveTypeController,
          decoration: InputDecoration(
            hintText: 'Enter leave type name',
            hintStyle: MyTextTheme.mediumBCN.copyWith(
              fontSize: 14.sp,
              color: const Color(0xFF94A3B8),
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
          style: MyTextTheme.mediumBCB.copyWith(
            fontSize: 14.sp,
            color: const Color(0xFF1E293B),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter leave type name';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildNoOfDaysField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Number of Days *',
          style: MyTextTheme.mediumBCB.copyWith(
            fontSize: 14.sp,
            color: const Color(0xFF374151),
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          controller: _noOfDaysController,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            hintText: 'Enter number of days',
            hintStyle: MyTextTheme.mediumBCN.copyWith(
              fontSize: 14.sp,
              color: const Color(0xFF94A3B8),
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
          style: MyTextTheme.mediumBCB.copyWith(
            fontSize: 14.sp,
            color: const Color(0xFF1E293B),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter number of days';
            }
            final days = int.tryParse(value);
            if (days == null || days <= 0) {
              return 'Please enter a valid number of days';
            }
            return null;
          },
        ),
      ],
    );
  }


  Widget _buildActionButtons() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(16.r),
          bottomRight: Radius.circular(16.r),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => Get.back(),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFFE2E8F0)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 12.h),
              ),
              child: Text(
                'Cancel',
                style: MyTextTheme.mediumBCB.copyWith(
                  fontSize: 14.sp,
                  color: const Color(0xFF64748B),
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: ElevatedButton(
              onPressed: _saveLeave,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColor.primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 12.h),
              ),
              child: Text(
                widget.isEdit ? 'Update' : 'Save',
                style: MyTextTheme.mediumBCB.copyWith(
                  fontSize: 14.sp,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _saveLeave() {
    if (_formKey.currentState!.validate()) {
      final leaveType = _leaveTypeController.text.trim();
      final noOfDays = int.parse(_noOfDaysController.text.trim());
      
      widget.onSave(leaveType, noOfDays, 0);
      Get.back();
    }
  }
}
