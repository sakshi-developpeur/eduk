import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import '../../../app_manager/utils/app_color.dart';
import '../../../app_manager/common/my_text_theme.dart';
import '../../../app_manager/utils/constant.dart';
import '../../../core/value/dimension.dart';
import '../../../core/base/baseController.dart';
import '../../../data_modal/teacher_models.dart';
import '../../../data_modal/student_registration_models.dart';
import 'admin_ct_approval_controller.dart';

class AdminCTApprovalView extends BasePage<AdminCTApprovalController> {
  const AdminCTApprovalView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: MyAppbar(
        title: 'Assign Class Teacher',
        action: [
          IconButton(
            style: IconButton.styleFrom(
              backgroundColor: AppColor.surfaceColor.withValues(alpha: 0.1),
              shape: CircleBorder(),
            ),
            onPressed: controller.refreshData,
            icon: Icon(Icons.refresh),
          ),
        ],
      ),
      body: Obx(() {
        print('Building CT Approval view - isLoading: ${controller.isLoading}, teachers count: ${controller.teachers.length}');
        
        if (controller.isLoading) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Lottie.asset(
                  Constant.loading,
                  width: 200,
                  height: 200,
                ),
                Text(
                  'Loading teachers...',
                  style: MyTextTheme.largeBCB.copyWith(
                    color: AppColor.textPrimary,
                  ),
                ),
              ],
            ),
          );
        }
        
        if (controller.teachers.isEmpty) {
          return _buildEmptyState();
        }
        
        // This will react to refreshTrigger changes
        final _ = controller.refreshTrigger.value;
            
        return LayoutBuilder(
          builder: (context, constraints) {
            // For mobile and small screens, use card layout
            if (constraints.maxWidth < 768) {
              return _buildMobileLayout();
            }
            // For tablets and larger screens, use table layout
            else {
              return _buildTabletLayout();
            }
          },
        );
      }),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.people_outline,
            size: 80,
            color: Colors.grey.shade400,
          ),
          Spacing.h(16),
          Text(
            'No Teachers Found',
            style: MyTextTheme.largeBCB.copyWith(color: Colors.grey.shade600),
          ),
          Spacing.h(8),
          Text(
            'Teachers will appear here once they are registered',
            style: MyTextTheme.mediumBCN.copyWith(color: Colors.grey.shade500),
            textAlign: TextAlign.center,
          ),
          Spacing.h(24),
          ElevatedButton.icon(
            onPressed: controller.loadTeachers,
            icon: Icon(Icons.refresh),
            label: Text('Refresh'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColor.primaryColor,
              foregroundColor: Colors.white,
              padding: AppPaddings.symmetric(h: 24, v: 12),
              shape: RoundedRectangleBorder(
                borderRadius: AppRadius.all(8),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileLayout() {
    return Padding(
      padding: AppPaddings.all(12),
      child: ListView.separated(
        itemCount: controller.teachers.length,
        separatorBuilder: (_, __) => Spacing.h(12),
        itemBuilder: (context, index) {
          final teacher = controller.teachers[index];
          return _buildMobileCard(teacher);
        },
      ),
    );
  }

  Widget _buildMobileCard(TeacherModel teacher) {
    final isCT = controller.isClassTeacher(teacher);
    final isAssigning = controller.isAssigningTeacher(teacher.teacherId!);
    
    return Container(
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadius.all(12),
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
          // Header with name and role
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColor.primaryColor.withValues(alpha: 0.1),
                child: Text(
                  teacher.initials,
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: AppColor.primaryColor,
                  ),
                ),
              ),
              Spacing.w(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      teacher.fullName,
                      style: MyTextTheme.mediumBCB,
                    ),
                    Spacing.h(2),
                    Text(
                      teacher.email ?? '-',
                      style: MyTextTheme.smallBCN.copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              _buildRoleBadge(isCT),
            ],
          ),
          
          Spacing.h(16),
          
          // Class and Section Info
          if (!isAssigning) ...[
            _buildInfoRow('Class', teacher.className ?? 'Not assigned'),
            Spacing.h(8),
            _buildInfoRow('Section', teacher.sectionName ?? 'Not assigned'),
          ] else ...[
            // Assignment dropdowns
            _buildDropdownRow(
              'Class',
              DropdownButton<ClassModel>(
                hint: Text('Select Class', style: MyTextTheme.smallBCN),
                value: controller.getValidSelectedClass(teacher.teacherId!),
                isExpanded: true,
                items: _buildUniqueClassItems(controller.classes),
                onChanged: (c) => controller.onClassSelected(teacher.teacherId!, c),
              ),
            ),
            Spacing.h(8),
            _buildDropdownRow(
              'Section',
              DropdownButton<SectionModel>(
                hint: Text('Select Section', style: MyTextTheme.smallBCN),
                value: controller.getValidSelectedSection(teacher.teacherId!),
                isExpanded: true,
                items: _buildUniqueSectionItems(controller.sections),
                onChanged: (s) => controller.onSectionSelected(teacher.teacherId!, s),
              ),
            ),
          ],
          
          Spacing.h(16),
          
          // Action buttons
          _buildMobileActionButtons(teacher, isCT, isAssigning),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      children: [
        SizedBox(
          width: 80,
          child: Text(
            label,
            style: MyTextTheme.smallBCB.copyWith(color: Colors.grey.shade600),
          ),
        ),
        Text(
          ': ',
          style: MyTextTheme.smallBCN,
        ),
        Expanded(
          child: Text(
            value,
            style: MyTextTheme.smallBCN,
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownRow(String label, Widget dropdown) {
    return Row(
      children: [
        SizedBox(
          width: 80,
          child: Text(
            label,
            style: MyTextTheme.smallBCB.copyWith(color: Colors.grey.shade600),
          ),
        ),
        Text(
          ': ',
          style: MyTextTheme.smallBCN,
        ),
        Expanded(child: dropdown),
      ],
    );
  }

  Widget _buildRoleBadge(bool isCT) {
    return Container(
      padding: AppPaddings.symmetric(h: 8, v: 4),
      decoration: BoxDecoration(
        color: isCT ? Colors.green : Colors.grey.shade300,
        borderRadius: AppRadius.all(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isCT ? Icons.person : Icons.person_outline,
            size: 14,
            color: isCT ? Colors.white : Colors.grey.shade600,
          ),
          Spacing.w(4),
          Text(
            isCT ? 'CT' : 'T',
            style: MyTextTheme.smallBCB.copyWith(
              color: isCT ? Colors.white : Colors.grey.shade600,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileActionButtons(TeacherModel teacher, bool isCT, bool isAssigning) {
    if (isAssigning) {
      return Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () => controller.assignClassSection(teacher.teacherId!),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: AppPaddings.symmetric(v: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: AppRadius.all(8),
                ),
              ),
              child: Text('Assign', style: MyTextTheme.smallBCB.copyWith(color: Colors.white)),
            ),
          ),
          Spacing.w(12),
          Expanded(
            child: ElevatedButton(
              onPressed: () => controller.revertAssignment(teacher.teacherId!),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey.shade600,
                foregroundColor: Colors.white,
                padding: AppPaddings.symmetric(v: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: AppRadius.all(8),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.refresh, size: 16, color: Colors.white),
                  Spacing.w(4),
                  Text('Revert', style: MyTextTheme.smallBCB.copyWith(color: Colors.white)),
                ],
              ),
            ),
          ),
        ],
      );
    }

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          if (isCT) {
            controller.makeTeacher(teacher.teacherId!);
          } else {
            controller.makeClassTeacher(teacher.teacherId!);
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: isCT ? Colors.orange : AppColor.primaryColor,
          foregroundColor: Colors.white,
          padding: AppPaddings.symmetric(v: 12),
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.all(8),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isCT) ...[
              Icon(Icons.refresh, size: 16, color: Colors.white),
              Spacing.w(8),
            ],
            Text(
              isCT ? 'Make Teacher' : 'Make Class Teacher',
              style: MyTextTheme.smallBCB.copyWith(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabletLayout() {
    return Padding(
      padding: AppPaddings.all(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: AppRadius.all(12),
          boxShadow: [
            BoxShadow(
              color: AppColor.shadowColor,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            // Table Header
            Container(
              padding: AppPaddings.all(16),
              decoration: BoxDecoration(
                color: AppColor.primaryColor,
                borderRadius: AppRadius.only(topLeft: 12, topRight: 12),
              ),
              child: Row(
                children: [
                  Expanded(flex: 2, child: Text('NAME', style: MyTextTheme.mediumBCB.copyWith(color: Colors.white))),
                  Expanded(flex: 2, child: Text('EMAIL', style: MyTextTheme.mediumBCB.copyWith(color: Colors.white))),
                  Expanded(flex: 1, child: Text('ROLE', style: MyTextTheme.mediumBCB.copyWith(color: Colors.white))),
                  Expanded(flex: 1, child: Text('CLASS', style: MyTextTheme.mediumBCB.copyWith(color: Colors.white))),
                  Expanded(flex: 1, child: Text('SECTION', style: MyTextTheme.mediumBCB.copyWith(color: Colors.white))),
                  Expanded(flex: 2, child: Text('ACTIONS', style: MyTextTheme.mediumBCB.copyWith(color: Colors.white))),
                ],
              ),
            ),
            // Table Body
            Expanded(
              child: ListView.separated(
                itemCount: controller.teachers.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final teacher = controller.teachers[index];
                  return _buildTableRow(teacher);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTableRow(TeacherModel teacher) {
    final isCT = controller.isClassTeacher(teacher);
    final isAssigning = controller.isAssigningTeacher(teacher.teacherId!);
    
    return Container(
      padding: AppPaddings.all(16),
      child: Row(
        children: [
          // NAME
          Expanded(
            flex: 2,
            child: Text(
              teacher.fullName,
              style: MyTextTheme.mediumBCN,
            ),
          ),
          // EMAIL
          Expanded(
            flex: 2,
            child: Text(
              teacher.email ?? '-',
              style: MyTextTheme.mediumBCN,
            ),
          ),
          // ROLE
          Expanded(
            flex: 1,
            child: _buildRoleBadge(isCT),
          ),
          // CLASS
          Expanded(
            flex: 1,
            child: isAssigning
                ? DropdownButton<ClassModel>(
                    hint: Text('Select', style: MyTextTheme.smallBCN),
                    value: controller.getValidSelectedClass(teacher.teacherId!),
                    isExpanded: true,
                    items: _buildUniqueClassItems(controller.classes),
                    onChanged: (c) => controller.onClassSelected(teacher.teacherId!, c),
                  )
                : Text(
                    teacher.className ?? '-',
                    style: MyTextTheme.mediumBCN,
                  ),
          ),
          // SECTION
          Expanded(
            flex: 1,
            child: isAssigning
                ? DropdownButton<SectionModel>(
                    hint: Text('Select', style: MyTextTheme.smallBCN),
                    value: controller.getValidSelectedSection(teacher.teacherId!),
                    isExpanded: true,
                    items: _buildUniqueSectionItems(controller.sections),
                    onChanged: (s) => controller.onSectionSelected(teacher.teacherId!, s),
                  )
                : Text(
                    teacher.sectionName ?? '-',
                    style: MyTextTheme.mediumBCN,
                  ),
          ),
          // ACTIONS
          Expanded(
            flex: 2,
            child: _buildActionButtons(teacher, isCT, isAssigning),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(TeacherModel teacher, bool isCT, bool isAssigning) {
    if (isAssigning) {
      return Row(
        children: [
          ElevatedButton(
            onPressed: () => controller.assignClassSection(teacher.teacherId!),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
              padding: AppPaddings.symmetric(h: 8, v: 6),
              shape: RoundedRectangleBorder(
                borderRadius: AppRadius.all(6),
              ),
            ),
            child: Text('Assign', style: MyTextTheme.smallBCB.copyWith(color: Colors.white)),
          ),
          Spacing.w(4),
          ElevatedButton(
            onPressed: () => controller.revertAssignment(teacher.teacherId!),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey.shade600,
              foregroundColor: Colors.white,
              padding: AppPaddings.symmetric(h: 8, v: 6),
              shape: RoundedRectangleBorder(
                borderRadius: AppRadius.all(6),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.refresh, size: 14, color: Colors.white),
                Spacing.w(2),
                Text('Revert', style: MyTextTheme.smallBCB.copyWith(color: Colors.white)),
              ],
            ),
          ),
        ],
      );
    }

    return ElevatedButton(
      onPressed: () {
        if (isCT) {
          controller.makeTeacher(teacher.teacherId!);
        } else {
          controller.makeClassTeacher(teacher.teacherId!);
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isCT ? Colors.orange : AppColor.primaryColor,
        foregroundColor: Colors.white,
        padding: AppPaddings.symmetric(h: 8, v: 6),
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.all(6),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isCT) ...[
            Icon(Icons.refresh, size: 14, color: Colors.white),
            Spacing.w(2),
          ],
          Text(
            isCT ? 'Make Teacher' : 'Make CT',
            style: MyTextTheme.smallBCB.copyWith(color: Colors.white),
          ),
        ],
      ),
    );
  }

  // Helper methods to create unique dropdown items
  List<DropdownMenuItem<ClassModel>> _buildUniqueClassItems(List<ClassModel> classes) {
    // Remove duplicates based on classId
    final uniqueClasses = <int, ClassModel>{};
    for (final cls in classes) {
      uniqueClasses[cls.classId] = cls;
    }
    
    return uniqueClasses.values.map((c) {
      return DropdownMenuItem(
        value: c,
        child: Text(c.className, style: MyTextTheme.smallBCN),
      );
    }).toList();
  }

  List<DropdownMenuItem<SectionModel>> _buildUniqueSectionItems(List<SectionModel> sections) {
    // Remove duplicates based on sectionId
    final uniqueSections = <int, SectionModel>{};
    for (final section in sections) {
      uniqueSections[section.sectionId] = section;
    }
    
    return uniqueSections.values.map((s) {
      return DropdownMenuItem(
        value: s,
        child: Text(s.sectionName, style: MyTextTheme.smallBCN),
      );
    }).toList();
  }
}
