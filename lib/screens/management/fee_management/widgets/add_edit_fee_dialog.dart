import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/data_modal/student_registration_models.dart';
import 'package:venture_edu_pro/data_modal/stream_model.dart' as stream_model;

class AddEditFeeDialog extends StatefulWidget {
  final String title;
  final int? initialClassId;
  final int? initialStreamId;
  final double? initialTuitionFee;
  final double? initialExamFee;
  final List<ClassModel> classes;
  final List<stream_model.StreamModel> streams;
  final Function(int classId, int streamId, double tuitionFee, double examFee) onSave;

  const AddEditFeeDialog({
    super.key,
    required this.title,
    required this.onSave,
    required this.classes,
    required this.streams,
    this.initialClassId,
    this.initialStreamId,
    this.initialTuitionFee,
    this.initialExamFee,
  });

  @override
  State<AddEditFeeDialog> createState() => _AddEditFeeDialogState();
}

class _AddEditFeeDialogState extends State<AddEditFeeDialog> {
  late TextEditingController _tuitionFeeController;
  late TextEditingController _examFeeController;
  ClassModel? _selectedClass;
  stream_model.StreamModel? _selectedStream;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _tuitionFeeController = TextEditingController(
      text: widget.initialTuitionFee?.toStringAsFixed(0) ?? '',
    );
    _examFeeController = TextEditingController(
      text: widget.initialExamFee?.toStringAsFixed(0) ?? '',
    );
    
    // Set initial class if provided
    if (widget.initialClassId != null) {
      _selectedClass = widget.classes.firstWhereOrNull(
        (c) => c.classId == widget.initialClassId,
      );
    }
    
    // Set initial stream if provided
    if (widget.initialStreamId != null) {
      _selectedStream = widget.streams.firstWhereOrNull(
        (s) => s.streamId == widget.initialStreamId,
      );
    }
  }

  @override
  void dispose() {
    _tuitionFeeController.dispose();
    _examFeeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.8,
        ),
        width: MediaQuery.of(context).size.width * 0.9,
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: AppColor.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    Icons.receipt_long_rounded,
                    color: AppColor.primaryColor,
                    size: 24.w,
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: MyTextTheme.largeBCB.copyWith(
                          fontSize: 18.sp,
                          color: const Color(0xFF1F2937),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        'Configure fee structure for class and stream',
                        style: MyTextTheme.smallBCN.copyWith(
                          fontSize: 12.sp,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3F4F6),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Icon(
                      Icons.close_rounded,
                      color: const Color(0xFF6B7280),
                      size: 20.w,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 24.h),
            
            // Form
            Flexible(
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Class Dropdown
                      Container(
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: const Color(0xFFE2E8F0),
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Class *',
                              style: MyTextTheme.mediumBCB.copyWith(
                                fontSize: 14.sp,
                                color: const Color(0xFF374151),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            DropdownButtonFormField<ClassModel>(
                              value: _selectedClass,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFD1D5DB),
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFD1D5DB),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                  borderSide: BorderSide(
                                    color: AppColor.primaryColor,
                                    width: 2,
                                  ),
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 12.w,
                                  vertical: 8.h,
                                ),
                              ),
                              hint: Text(
                                'Select Class',
                                style: MyTextTheme.smallBCN.copyWith(
                                  color: const Color(0xFF9CA3AF),
                                ),
                              ),
                              items: widget.classes.map((classModel) {
                                return DropdownMenuItem<ClassModel>(
                                  value: classModel,
                                  child: Text(
                                    classModel.className,
                                    style: MyTextTheme.smallBCB.copyWith(
                                      color: const Color(0xFF374151),
                                    ),
                                  ),
                                );
                              }).toList(),
                              onChanged: (ClassModel? newValue) {
                                setState(() {
                                  _selectedClass = newValue;
                                });
                              },
                              validator: (value) {
                                if (value == null) {
                                  return 'Please select a class';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 16.h),
                      
                      // Stream Dropdown
                      Container(
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: const Color(0xFFE2E8F0),
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Stream *',
                              style: MyTextTheme.mediumBCB.copyWith(
                                fontSize: 14.sp,
                                color: const Color(0xFF374151),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            DropdownButtonFormField<stream_model.StreamModel>(
                              value: _selectedStream,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFD1D5DB),
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFD1D5DB),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                  borderSide: BorderSide(
                                    color: AppColor.primaryColor,
                                    width: 2,
                                  ),
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 12.w,
                                  vertical: 8.h,
                                ),
                              ),
                              hint: Text(
                                'Select Stream',
                                style: MyTextTheme.smallBCN.copyWith(
                                  color: const Color(0xFF9CA3AF),
                                ),
                              ),
                              items: widget.streams.map((streamModel) {
                                return DropdownMenuItem<stream_model.StreamModel>(
                                  value: streamModel,
                                  child: Text(
                                    streamModel.streamName,
                                    style: MyTextTheme.smallBCB.copyWith(
                                      color: const Color(0xFF374151),
                                    ),
                                  ),
                                );
                              }).toList(),
                              onChanged: (stream_model.StreamModel? newValue) {
                                setState(() {
                                  _selectedStream = newValue;
                                });
                              },
                              validator: (value) {
                                if (value == null) {
                                  return 'Please select a stream';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 16.h),
                      
                      // Tuition Fee
                      Container(
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: const Color(0xFFE2E8F0),
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Tuition Fee *',
                              style: MyTextTheme.mediumBCB.copyWith(
                                fontSize: 14.sp,
                                color: const Color(0xFF374151),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            TextFormField(
                              controller: _tuitionFeeController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                hintText: 'Enter tuition fee amount',
                                hintStyle: MyTextTheme.smallBCN.copyWith(
                                  color: const Color(0xFF9CA3AF),
                                ),
                                prefixText: '₹ ',
                                prefixStyle: MyTextTheme.smallBCB.copyWith(
                                  color: const Color(0xFF374151),
                                  fontWeight: FontWeight.w500,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFD1D5DB),
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFD1D5DB),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                  borderSide: BorderSide(
                                    color: AppColor.primaryColor,
                                    width: 2,
                                  ),
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 12.w,
                                  vertical: 12.h,
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter tuition fee';
                                }
                                if (double.tryParse(value) == null) {
                                  return 'Please enter a valid amount';
                                }
                                if (double.parse(value) < 0) {
                                  return 'Amount cannot be negative';
                                }
                                return null;
                              },
                              textInputAction: TextInputAction.next,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 16.h),
                      
                      // Exam Fee
                      Container(
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: const Color(0xFFE2E8F0),
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Exam Fee *',
                              style: MyTextTheme.mediumBCB.copyWith(
                                fontSize: 14.sp,
                                color: const Color(0xFF374151),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            TextFormField(
                              controller: _examFeeController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                hintText: 'Enter exam fee amount',
                                hintStyle: MyTextTheme.smallBCN.copyWith(
                                  color: const Color(0xFF9CA3AF),
                                ),
                                prefixText: '₹ ',
                                prefixStyle: MyTextTheme.smallBCB.copyWith(
                                  color: const Color(0xFF374151),
                                  fontWeight: FontWeight.w500,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFD1D5DB),
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                  borderSide: const BorderSide(
                                    color: Color(0xFFD1D5DB),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                  borderSide: BorderSide(
                                    color: AppColor.primaryColor,
                                    width: 2,
                                  ),
                                ),
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 12.w,
                                  vertical: 12.h,
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter exam fee';
                                }
                                if (double.tryParse(value) == null) {
                                  return 'Please enter a valid amount';
                                }
                                if (double.parse(value) < 0) {
                                  return 'Amount cannot be negative';
                                }
                                return null;
                              },
                              textInputAction: TextInputAction.done,
                              onFieldSubmitted: (_) => _handleSave(),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 32.h),
                      
                      // Action Buttons
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () => Get.back(),
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 14.h),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF3F4F6),
                                  borderRadius: BorderRadius.circular(12.r),
                                  border: Border.all(
                                    color: const Color(0xFFD1D5DB),
                                    width: 1,
                                  ),
                                ),
                                child: Text(
                                  'Cancel',
                                  style: MyTextTheme.mediumBCB.copyWith(
                                    color: const Color(0xFF6B7280),
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: GestureDetector(
                              onTap: _handleSave,
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 14.h),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      AppColor.primaryColor,
                                      AppColor.primaryColor.withOpacity(0.8),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(12.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColor.primaryColor.withOpacity(0.3),
                                      blurRadius: 8,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Text(
                                  'Save',
                                  style: MyTextTheme.mediumBCB.copyWith(
                                    color: Colors.white,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleSave() {
    if (_formKey.currentState!.validate() && 
        _selectedClass != null && 
        _selectedStream != null) {
      final tuitionFee = double.parse(_tuitionFeeController.text.trim());
      final examFee = double.parse(_examFeeController.text.trim());
      
      widget.onSave(
        _selectedClass!.classId,
        _selectedStream!.streamId,
        tuitionFee,
        examFee,
      );
      Get.back();
    }
  }
}
