import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../app_manager/common/my_text_theme.dart';
import '../../../app_manager/utils/app_color.dart';
import '../../../core/value/dimension.dart';

class RoleSelectionWidget extends StatelessWidget {
  final String? selectedRole;
  final Function(String?) onRoleChanged;

  const RoleSelectionWidget({
    super.key,
    required this.selectedRole,
    required this.onRoleChanged,
  });

  static const List<String> availableRoles = [
    'TEACHER',
    'ACCOUNT',
    'HR',
    'ADMIN',
    'STUDENT',
    'CLASSTEACHER',
    'MANAGEMENT',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Role',
          style: MyTextTheme.mediumBCB.copyWith(color: AppColor.textPrimary),
        ),

        Spacing.h(8),

        Text(
          'Choose one role for this account',
          style: MyTextTheme.smallBCN.copyWith(color: AppColor.textSecondary),
        ),

        Spacing.h(12),

        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: availableRoles.map((role) {
            final isSelected = selectedRole == role;
            return GestureDetector(
              onTap: () {
                if (isSelected) {
                  onRoleChanged(null); // Deselect if already selected
                } else {
                  onRoleChanged(role); // Select new role
                }
              },
              child: Container(
                padding: AppPaddings.symmetric(h: 16, v: 12),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColor.primaryColor
                      : AppColor.cardColor,
                  borderRadius: AppRadius.all(8),
                  border: Border.all(
                    color: isSelected
                        ? AppColor.primaryColor
                        : AppColor.borderColor,
                    width: 1.5,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isSelected
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      size: 16.w,
                      color: isSelected ? Colors.white : AppColor.textSecondary,
                    ),
                    Spacing.w(6),
                    Text(
                      role,
                      style: MyTextTheme.smallBCB.copyWith(
                        color: isSelected ? Colors.white : AppColor.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
