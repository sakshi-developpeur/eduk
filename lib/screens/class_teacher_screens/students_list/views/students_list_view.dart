import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/app_manager/loading_widget.dart';
import 'package:venture_edu_pro/app_manager/my_appbar.dart';
import 'package:venture_edu_pro/app_manager/no_data_found_widget.dart';
import 'package:venture_edu_pro/app_manager/utils/app_color.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import '../controllers/students_list_controller.dart';

class StudentsListView extends BasePage<StudentsListController> {
  const StudentsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppbar(title: 'Students List'),
      body: Obx(() {
        final items = controller.filteredStudents;

        return RefreshIndicator(
          onRefresh: controller.refreshList,
          color: AppColor.primaryColor,
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: _Header(
                  classLabel: 'Class ${controller.classId.value}',
                  sectionLabel: 'Section ${controller.sectionId.value}',
                  count: items.length,
                ),
              ),
              SliverToBoxAdapter(child: const SizedBox(height: 12)),
              SliverToBoxAdapter(
                child: _SearchAndFilters(controller: controller),
              ),
              if (controller.isLoading)
                const SliverToBoxAdapter(child: LoadingWidget()),
              if (!controller.isLoading && items.isEmpty)
                const SliverToBoxAdapter(child: NoDataFoundWidget()),
              if (!controller.isLoading && items.isNotEmpty)
                SliverPadding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  sliver: SliverList.builder(
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final s = items[index];
                      return _StudentCard(
                        name: '${s.firstName} ${s.lastName}',
                        roll: s.rollNo,
                        classSection: '${s.mobileNumber} - ${s.studentId}',
                        gender: s.gender,
                        delayMs: 30 * index,
                      );
                    },
                  ),
                ),
            ],
          ),
        );
      }),
      backgroundColor: Colors.grey[50],
    );
  }
}

class _Header extends StatelessWidget {
  final String classLabel;
  final String sectionLabel;
  final int count;
  const _Header({
    required this.classLabel,
    required this.sectionLabel,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: [
            AppColor.primaryColor.withOpacity(0.95),
            AppColor.primaryColor.withOpacity(0.70),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColor.primaryColor.withOpacity(0.35),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 46,
            width: 46,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.group, color: AppColor.primaryColor),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  classLabel,
                  style: MyTextTheme.largeBCB.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  sectionLabel,
                  style: MyTextTheme.mediumBCB.copyWith(
                    color: Colors.white70,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '$count students',
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.primaryColor,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchAndFilters extends StatelessWidget {
  final StudentsListController controller;
  const _SearchAndFilters({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x11000000),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search by name or roll no',
                prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 14,
                ),
              ),
              onChanged: (v) => controller.searchQuery.value = v,
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

class _StudentCard extends StatelessWidget {
  final String name;
  final int roll;
  final String classSection;
  final String gender;
  final int delayMs;
  const _StudentCard({
    required this.name,
    required this.roll,
    required this.classSection,
    required this.gender,
    required this.delayMs,
  });

  @override
  Widget build(BuildContext context) {
    final initials = name.trim().isEmpty ? '?' : name.trim()[0].toUpperCase();
    final color = gender.toLowerCase().startsWith('f')
        ? Colors.pinkAccent
        : Colors.blueAccent;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.92, end: 1),
      duration: Duration(milliseconds: 260 + delayMs),
      curve: Curves.easeOutBack,
      builder: (context, scale, child) {
        return Transform.scale(scale: scale, child: child);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x11000000),
              blurRadius: 12,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: color.withOpacity(0.15),
              child: Text(
                initials,
                style: MyTextTheme.largeBCB.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: MyTextTheme.mediumBCB.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColor.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Roll $roll • $classSection',
                    style: MyTextTheme.smallBCB.copyWith(
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                gender.isEmpty ? 'NA' : gender,
                style: MyTextTheme.smallBCB.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
