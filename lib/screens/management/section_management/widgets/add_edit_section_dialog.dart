import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/data_modal/student_registration_models.dart';

class AddEditSectionDialog extends StatefulWidget {
  final String title;
  final int? initialClassId;
  final String initialSectionName;
  final List<ClassModel> classes;
  final Function(int classId, String sectionName) onSave;

  const AddEditSectionDialog({
    super.key,
    required this.title,
    required this.onSave,
    required this.classes,
    this.initialClassId,
    this.initialSectionName = '',
  });

  @override
  State<AddEditSectionDialog> createState() => _AddEditSectionDialogState();
}

class _AddEditSectionDialogState extends State<AddEditSectionDialog> {
  late TextEditingController _sectionNameController;
  ClassModel? _selectedClass;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _sectionNameController = TextEditingController(text: widget.initialSectionName);
    
    // Set initial class if provided
    if (widget.initialClassId != null) {
      _selectedClass = widget.classes.firstWhereOrNull(
        (c) => c.classId == widget.initialClassId,
      );
    }
  }

  @override
  void dispose() {
    _sectionNameController.dispose();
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
                    Icons.view_week_rounded,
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
                      // Class Selection
                      Text(
                        'Select Class',
                        style: MyTextTheme.mediumBCB.copyWith(
                          fontSize: 14.sp,
                          color: const Color(0xFF374151),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xFFD1D5DB)),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: DropdownButtonFormField<ClassModel>(
                          value: _selectedClass,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                            hintText: 'Select a class',
                            hintStyle: MyTextTheme.mediumBCN.copyWith(
                              color: const Color(0xFF9CA3AF),
                              fontSize: 14.sp,
                            ),
                          ),
                          items: widget.classes.map((ClassModel classModel) {
                            return DropdownMenuItem<ClassModel>(
                              value: classModel,
                              child: Text(
                                classModel.className,
                                style: MyTextTheme.mediumBCN.copyWith(
                                  fontSize: 14.sp,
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
                      ),
                      SizedBox(height: 16.h),
                      
                      // Section Name
                      Text(
                        'Section Name',
                        style: MyTextTheme.mediumBCB.copyWith(
                          fontSize: 14.sp,
                          color: const Color(0xFF374151),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      TextFormField(
                        controller: _sectionNameController,
                        decoration: InputDecoration(
                          hintText: 'Enter section name (e.g., A, B, C)',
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
                            return 'Please enter section name';
                          }
                          if (value.trim().length < 1) {
                            return 'Section name must be at least 1 character';
                          }
                          return null;
                        },
                        textInputAction: TextInputAction.done,
                        onFieldSubmitted: (_) => _handleSave(),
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
                                widget.initialSectionName.isEmpty ? 'Add Section' : 'Update Section',
                                style: MyTextTheme.mediumBCB.copyWith(
                                  color: Colors.white,
                                  fontSize: 12.sp,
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

  void _handleSave() {
    if (_formKey.currentState!.validate() && _selectedClass != null) {
      widget.onSave(_selectedClass!.classId, _sectionNameController.text.trim());
      Get.back();
    }
  }
}
