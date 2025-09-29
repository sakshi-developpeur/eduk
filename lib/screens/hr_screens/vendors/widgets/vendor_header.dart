import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/common/my_text_theme.dart';
import 'package:venture_edu_pro/core/value/dimension.dart';
import 'package:venture_edu_pro/screens/hr_screens/vendors/controllers/vendor_controller.dart';

class VendorHeader extends StatelessWidget {
  final VendorController controller;

  const VendorHeader({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: AppPaddings.all(16),
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppRadius.all(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Obx(
        () => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Vendor Statistics',
              style: MyTextTheme.bold(20, Colors.black87),
            ),
            Spacing.h(16),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Total Vendors',
                    controller.statistics['total']?.toString() ?? '0',
                    Colors.blue,
                    Icons.business,
                  ),
                ),
                Spacing.w(12),
                Expanded(
                  child: _buildStatCard(
                    'Bus Agencies',
                    controller.statistics['bus_agency']?.toString() ?? '0',
                    Colors.green,
                    Icons.directions_bus,
                  ),
                ),
              ],
            ),
            Spacing.h(12),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Food Suppliers',
                    controller.statistics['food_supplier']?.toString() ?? '0',
                    Colors.orange,
                    Icons.restaurant,
                  ),
                ),
                Spacing.w(12),
                Expanded(
                  child: _buildStatCard(
                    'Others',
                    controller.statistics['other']?.toString() ?? '0',
                    Colors.purple,
                    Icons.category,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String count,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: AppPaddings.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: AppRadius.all(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          Spacing.h(8),
          Text(count, style: MyTextTheme.bold(18, color)),
          Spacing.h(4),
          Text(title, style: MyTextTheme.normal(12, Colors.grey[600]!)),
        ],
      ),
    );
  }
}
