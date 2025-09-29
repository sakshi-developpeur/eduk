import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';

class AddEditPeriodDialog extends StatefulWidget {
  final String title;
  final String initialPeriodName;
  final String initialStartTime;
  final String initialEndTime;
  final Function(String periodName, String startTime, String endTime) onSave;

  const AddEditPeriodDialog({
    super.key,
    required this.title,
    required this.onSave,
    this.initialPeriodName = '',
    this.initialStartTime = '',
    this.initialEndTime = '',
  });

  @override
  State<AddEditPeriodDialog> createState() => _AddEditPeriodDialogState();
}

class _AddEditPeriodDialogState extends State<AddEditPeriodDialog> {
  late TextEditingController _periodNameController;
  String _startTime = '';
  String _endTime = '';
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _periodNameController = TextEditingController(text: widget.initialPeriodName);
    _startTime = widget.initialStartTime;
    _endTime = widget.initialEndTime;
  }

  @override
  void dispose() {
    _periodNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: double.infinity,
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.8,
        ),
        margin: EdgeInsets.symmetric(horizontal: 16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: EdgeInsets.fromLTRB(24.w, 20.h, 24.w, 16.h),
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
                    Icons.schedule_rounded,
                    color: Colors.white,
                    size: 24.w,
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      widget.title,
                      style: MyTextTheme.largeBCB.copyWith(
                        fontSize: 18.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: Icon(
                      Icons.close_rounded,
                      color: Colors.white,
                      size: 20.w,
                    ),
                  ),
                ],
              ),
            ),
            
            // Form Content
            Flexible(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(24.w),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Period Name
                      Text(
                        'Period Name or Number',
                        style: MyTextTheme.mediumBCB.copyWith(
                          fontSize: 14.sp,
                          color: const Color(0xFF374151),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      TextFormField(
                        controller: _periodNameController,
                        decoration: InputDecoration(
                          hintText: 'Enter Period Name or Number',
                          hintStyle: MyTextTheme.mediumBCN.copyWith(
                            color: const Color(0xFF9CA3AF),
                            fontSize: 14.sp,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide: BorderSide(color: const Color(0xFFD1D5DB)),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide: BorderSide(color: const Color(0xFFD1D5DB)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide: BorderSide(color: AppColor.primaryColor),
                          ),
                          contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter period name';
                          }
                          if (value.trim().length < 1) {
                            return 'Period name must be at least 1 character';
                          }
                          return null;
                        },
                        textInputAction: TextInputAction.next,
                      ),
                      SizedBox(height: 16.h),
                      
                      // Start Time
                      Text(
                        'Start Time',
                        style: MyTextTheme.mediumBCB.copyWith(
                          fontSize: 14.sp,
                          color: const Color(0xFF374151),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      GestureDetector(
                        onTap: _selectStartTime,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                          decoration: BoxDecoration(
                            border: Border.all(color: const Color(0xFFD1D5DB)),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  _startTime.isEmpty ? '--:--' : _startTime,
                                  style: MyTextTheme.mediumBCN.copyWith(
                                    fontSize: 14.sp,
                                    color: _startTime.isEmpty ? const Color(0xFF9CA3AF) : const Color(0xFF374151),
                                  ),
                                ),
                              ),
                              Icon(
                                Icons.access_time_rounded,
                                color: const Color(0xFF9CA3AF),
                                size: 20.w,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 16.h),
                      
                      // End Time
                      Text(
                        'End Time',
                        style: MyTextTheme.mediumBCB.copyWith(
                          fontSize: 14.sp,
                          color: const Color(0xFF374151),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      GestureDetector(
                        onTap: _selectEndTime,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                          decoration: BoxDecoration(
                            border: Border.all(color: const Color(0xFFD1D5DB)),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  _endTime.isEmpty ? '--:--' : _endTime,
                                  style: MyTextTheme.mediumBCN.copyWith(
                                    fontSize: 14.sp,
                                    color: _endTime.isEmpty ? const Color(0xFF9CA3AF) : const Color(0xFF374151),
                                  ),
                                ),
                              ),
                              Icon(
                                Icons.access_time_rounded,
                                color: const Color(0xFF9CA3AF),
                                size: 20.w,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 32.h),
                      
                      // Action Buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Get.back(),
                              style: OutlinedButton.styleFrom(
                                padding: EdgeInsets.symmetric(vertical: 12.h),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                side: BorderSide(
                                  color: const Color(0xFFD1D5DB),
                                  width: 1,
                                ),
                              ),
                              child: Text(
                                'Cancel',
                                style: MyTextTheme.mediumBCB.copyWith(
                                  color: const Color(0xFF6B7280),
                                  fontSize: 14.sp,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _handleSave,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColor.primaryColor,
                                foregroundColor: Colors.white,
                                padding: EdgeInsets.symmetric(vertical: 12.h),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                elevation: 0,
                              ),
                              child: Text(
                                widget.initialPeriodName.isEmpty ? 'Add Period' : 'Update Period',
                                style: MyTextTheme.mediumBCB.copyWith(
                                  color: Colors.white,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w500,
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

  Future<void> _selectStartTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _startTime.isNotEmpty 
          ? TimeOfDay(
              hour: int.parse(_startTime.split(':')[0]),
              minute: int.parse(_startTime.split(':')[1]),
            )
          : TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColor.primaryColor,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );
    
    if (picked != null) {
      setState(() {
        _startTime = '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
      });
    }
  }

  Future<void> _selectEndTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _endTime.isNotEmpty 
          ? TimeOfDay(
              hour: int.parse(_endTime.split(':')[0]),
              minute: int.parse(_endTime.split(':')[1]),
            )
          : TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColor.primaryColor,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );
    
    if (picked != null) {
      setState(() {
        _endTime = '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
      });
    }
  }

  void _handleSave() {
    if (_formKey.currentState!.validate()) {
      if (_startTime.isEmpty) {
        Get.snackbar(
          'Error',
          'Please select start time',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }
      if (_endTime.isEmpty) {
        Get.snackbar(
          'Error',
          'Please select end time',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return;
      }
      
      widget.onSave(_periodNameController.text.trim(), _startTime, _endTime);
      Get.back();
    }
  }
}
