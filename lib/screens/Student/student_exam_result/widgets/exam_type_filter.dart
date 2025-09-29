import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';

class ExamTypeFilter extends StatelessWidget {
  final List<String> availableTypes;
  final String selectedType;
  final Function(String) onTypeSelected;

  const ExamTypeFilter({
    Key? key,
    required this.availableTypes,
    required this.selectedType,
    required this.onTypeSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40.h,
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: availableTypes.length,
        itemBuilder: (context, index) {
          final type = availableTypes[index];
          final isSelected = type == selectedType;

          return Padding(
            padding: EdgeInsets.only(right: 8.w),
            child: GestureDetector(
              onTap: () => onTypeSelected(type),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColor.primaryColor
                      : AppColor.surfaceColor,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: isSelected
                        ? AppColor.primaryColor
                        : AppColor.borderColor,
                    width: 1.w,
                  ),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: AppColor.primaryColor.withOpacity(0.3),
                            blurRadius: 8.r,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: Center(
                  child: Text(
                    type,
                    style: MyTextTheme.smallBCB.copyWith(
                      color: isSelected
                          ? AppColor.surfaceColor
                          : AppColor.textPrimary,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
