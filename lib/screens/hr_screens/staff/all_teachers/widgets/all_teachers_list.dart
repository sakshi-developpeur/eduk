import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:venture_edu_pro/app_manager/no_data_found_widget.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import '../../../../../data_modal/teacher_models.dart';
import 'all_teachers_card.dart';

class AllTeachersList extends StatelessWidget {
  final List<TeacherModel> teachers;
  final Function(TeacherModel) onTeacherTap;
  final Function(TeacherModel) onEditTeacher;
  final Function(TeacherModel) onDeleteTeacher;

  const AllTeachersList({
    super.key,
    required this.teachers,
    required this.onTeacherTap,
    required this.onEditTeacher,
    required this.onDeleteTeacher,
  });

  @override
  Widget build(BuildContext context) {
    if (teachers.isEmpty) {
      return NoDataFoundWidget();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Results header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Teachers (${teachers.length})',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              'Tap to view details',
              style: MyTextTheme.smallBCN.copyWith(
                color: AppColor.textSecondary,
              ),
            ),
          ],
        ),

        Spacing.h(12),

        // Teachers list
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: teachers.length,
          itemBuilder: (context, index) {
            final teacher = teachers[index];
            return Padding(
              padding: EdgeInsets.only(bottom: 12.h),
              child: AllTeachersCard(
                teacher: teacher,
                onTap: () => onTeacherTap(teacher),
                onEdit: () => onEditTeacher(teacher),
                onDelete: () => onDeleteTeacher(teacher),
              ),
            );
          },
        ),
      ],
    );
  }
}
