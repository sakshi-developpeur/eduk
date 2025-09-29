import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';

class ExamSettingsHeader extends StatelessWidget {
  final TextEditingController examNameController;
  final Widget examTypeDropdown;
  final String classInfo;

  const ExamSettingsHeader({
    super.key,
    required this.examNameController,
    required this.examTypeDropdown,
    required this.classInfo,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with icon
          Row(
            children: [
              Container(
                width: 40.w,
                height: 40.w,
                decoration: BoxDecoration(
                  color: AppColor.primaryColor.withOpacity(0.1),
                  borderRadius: AppRadius.all(8),
                ),
                child: Icon(
                  Icons.edit_calendar_rounded,
                  color: AppColor.primaryColor,
                  size: 20.w,
                ),
              ),
              Spacing.w(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Create Exam Time Table',
                      style: MyTextTheme.largeBCB.copyWith(
                        color: AppColor.textPrimary,
                        fontSize: 18.sp,
                      ),
                    ),
                    Text(
                      classInfo,
                      style: MyTextTheme.mediumBCN.copyWith(
                        color: AppColor.textSecondary,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          Spacing.h(20),

          // Form fields - responsive layout
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth < 600) {
                // Mobile layout - stacked vertically
                return Column(
                  children: [
                    // Exam Name Field
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Exam Name *',
                          style: MyTextTheme.mediumBCB.copyWith(
                            color: AppColor.textPrimary,
                            fontSize: 14.sp,
                          ),
                        ),
                        Spacing.h(8),
                        TextFormField(
                          controller: examNameController,
                          decoration: InputDecoration(
                            hintText: 'e.g., Mid Term Examination',
                            hintStyle: MyTextTheme.mediumBCN.copyWith(
                              color: AppColor.textSecondary,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: AppRadius.all(8),
                              borderSide: BorderSide(
                                color: AppColor.borderColor,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: AppRadius.all(8),
                              borderSide: BorderSide(
                                color: AppColor.borderColor,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: AppRadius.all(8),
                              borderSide: BorderSide(
                                color: AppColor.primaryColor,
                              ),
                            ),
                            contentPadding: AppPaddings.symmetric(h: 16, v: 12),
                            filled: true,
                            fillColor: AppColor.surfaceColor,
                          ),
                          style: MyTextTheme.mediumBCN.copyWith(
                            color: AppColor.textPrimary,
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Exam name is required';
                            }
                            return null;
                          },
                        ),
                      ],
                    ),

                    Spacing.h(16),

                    // Exam Type Dropdown
                    examTypeDropdown,
                  ],
                );
              } else {
                // Desktop/tablet layout - side by side
                return Row(
                  children: [
                    // Exam Name Field
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Exam Name *',
                            style: MyTextTheme.mediumBCB.copyWith(
                              color: AppColor.textPrimary,
                              fontSize: 14.sp,
                            ),
                          ),
                          Spacing.h(8),
                          TextFormField(
                            controller: examNameController,
                            decoration: InputDecoration(
                              hintText: 'e.g., Mid Term Examination',
                              hintStyle: MyTextTheme.mediumBCN.copyWith(
                                color: AppColor.textSecondary,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: AppRadius.all(8),
                                borderSide: BorderSide(
                                  color: AppColor.borderColor,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: AppRadius.all(8),
                                borderSide: BorderSide(
                                  color: AppColor.borderColor,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: AppRadius.all(8),
                                borderSide: BorderSide(
                                  color: AppColor.primaryColor,
                                ),
                              ),
                              contentPadding: AppPaddings.symmetric(
                                h: 16,
                                v: 12,
                              ),
                              filled: true,
                              fillColor: AppColor.surfaceColor,
                            ),
                            style: MyTextTheme.mediumBCN.copyWith(
                              color: AppColor.textPrimary,
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Exam name is required';
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),

                    Spacing.w(16),

                    // Exam Type Dropdown
                    Expanded(child: examTypeDropdown),
                  ],
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
