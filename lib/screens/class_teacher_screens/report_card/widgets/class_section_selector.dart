import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../data_modal/student_registration_models.dart';
import '../controllers/report_card_controller.dart';

class ClassSectionSelector extends StatelessWidget {
  final List<ClassModel> classes;
  final List<SectionModel> sections;
  final ClassModel? selectedClass;
  final SectionModel? selectedSection;
  final Function(ClassModel?) onClassSelected;
  final Function(SectionModel?) onSectionSelected;
  final bool isLoading;

  const ClassSectionSelector({
    super.key,
    required this.classes,
    required this.sections,
    required this.selectedClass,
    required this.selectedSection,
    required this.onClassSelected,
    required this.onSectionSelected,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(16),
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
          Row(
            children: [
              Container(
                padding: AppPaddings.all(8),
                decoration: BoxDecoration(
                  color: AppColor.secondaryContainer,
                  borderRadius: AppRadius.all(8),
                ),
                child: Icon(
                  Icons.class_rounded,
                  color: AppColor.secondaryColor,
                  size: 20.sp,
                ),
              ),
              SizedBox(width: 12.w),
              Text(
                'Class & Section',
                style: MyTextTheme.largeBCB.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          
          // Responsive layout for mobile and tablet
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth < 600) {
                // Mobile layout - stacked
                return Column(
                  children: [
                    _buildClassDropdown(),
                    SizedBox(height: 16.h),
                    _buildSectionDropdown(),
                  ],
                );
              } else {
                // Tablet/Desktop layout - side by side
                return Row(
                  children: [
                    Expanded(child: _buildClassDropdown()),
                    SizedBox(width: 16.w),
                    Expanded(child: _buildSectionDropdown()),
                  ],
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildClassDropdown() {
    return GetBuilder<ReportCardController>(
      builder: (controller) {
        print('Building class dropdown with ${controller.classes.length} classes');
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Class',
              style: MyTextTheme.mediumBCB.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColor.textPrimary,
              ),
            ),
            SizedBox(height: 8.h),
            Container(
              decoration: BoxDecoration(
                borderRadius: AppRadius.all(12),
                border: Border.all(
                  color: selectedClass != null 
                      ? AppColor.primaryColor 
                      : AppColor.borderColor,
                  width: selectedClass != null ? 2 : 1,
                ),
              ),
              child: DropdownButtonFormField<ClassModel>(
                value: selectedClass,
                decoration: InputDecoration(
                  hintText: 'Select class',
                  hintStyle: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textHint,
                  ),
                  prefixIcon: Icon(
                    Icons.school_rounded,
                    color: AppColor.primaryColor,
                    size: 20.sp,
                  ),
                  border: InputBorder.none,
                  contentPadding: AppPaddings.symmetric(h: 16, v: 12),
                ),
                items: controller.classes.isEmpty 
                    ? [
                        DropdownMenuItem<ClassModel>(
                          value: null,
                          child: Text(
                            isLoading ? 'Loading classes...' : 'No classes available',
                            style: MyTextTheme.mediumBCN.copyWith(
                              color: AppColor.textHint,
                            ),
                          ),
                        ),
                      ]
                    : controller.classes.map((classModel) {
                        return DropdownMenuItem<ClassModel>(
                          value: classModel,
                          child: Text(
                            classModel.className,
                            style: MyTextTheme.mediumBCB.copyWith(
                              color: AppColor.textPrimary,
                            ),
                          ),
                        );
                      }).toList(),
                onChanged: isLoading ? null : onClassSelected,
                icon: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: AppColor.primaryColor,
                ),
                dropdownColor: AppColor.surfaceColor,
                isExpanded: true,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSectionDropdown() {
    return GetBuilder<ReportCardController>(
      builder: (controller) {
        print('Building section dropdown with ${controller.sections.length} sections');
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Section',
              style: MyTextTheme.mediumBCB.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColor.textPrimary,
              ),
            ),
            SizedBox(height: 8.h),
            Container(
              decoration: BoxDecoration(
                borderRadius: AppRadius.all(12),
                border: Border.all(
                  color: selectedSection != null 
                      ? AppColor.primaryColor 
                      : AppColor.borderColor,
                  width: selectedSection != null ? 2 : 1,
                ),
              ),
              child: DropdownButtonFormField<SectionModel>(
                value: selectedSection,
                decoration: InputDecoration(
                  hintText: 'Select section',
                  hintStyle: MyTextTheme.mediumBCN.copyWith(
                    color: AppColor.textHint,
                  ),
                  prefixIcon: Icon(
                    Icons.group_rounded,
                    color: AppColor.primaryColor,
                    size: 20.sp,
                  ),
                  border: InputBorder.none,
                  contentPadding: AppPaddings.symmetric(h: 16, v: 12),
                ),
                items: controller.sections.isEmpty 
                    ? [
                        DropdownMenuItem<SectionModel>(
                          value: null,
                          child: Text(
                            selectedClass == null 
                                ? 'Select class first'
                                : isLoading 
                                    ? 'Loading sections...' 
                                    : 'No sections available',
                            style: MyTextTheme.mediumBCN.copyWith(
                              color: AppColor.textHint,
                            ),
                          ),
                        ),
                      ]
                    : controller.sections.map((sectionModel) {
                        return DropdownMenuItem<SectionModel>(
                          value: sectionModel,
                          child: Text(
                            sectionModel.sectionName,
                            style: MyTextTheme.mediumBCB.copyWith(
                              color: AppColor.textPrimary,
                            ),
                          ),
                        );
                      }).toList(),
                onChanged: (selectedClass == null || isLoading) ? null : onSectionSelected,
                icon: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: AppColor.primaryColor,
                ),
                dropdownColor: AppColor.surfaceColor,
                isExpanded: true,
              ),
            ),
          ],
        );
      },
    );
  }
}
