import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import 'transport_info_card.dart';

class ServiceDetailsSection extends StatelessWidget {
  final String transportId;
  final String busId;
  final String monthlyFee;

  const ServiceDetailsSection({
    Key? key,
    required this.transportId,
    required this.busId,
    required this.monthlyFee,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Row(
          children: [
            Container(
              width: 32.w,
              height: 32.w,
              decoration: BoxDecoration(
                color: AppColor.errorColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Icon(
                Icons.location_on_rounded,
                size: 16.sp,
                color: AppColor.errorColor,
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                'Service Details',
                style: MyTextTheme.mediumBCB.copyWith(
                  color: AppColor.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          ],
        ),

        SizedBox(height: 16.h),

        // Transport ID Card
        TransportInfoCard(
          title: 'Transport ID',
          value: transportId,
          icon: Icons.link_rounded,
          backgroundColor: AppColor.errorColor.withOpacity(0.05),
          iconColor: AppColor.errorColor,
        ),

        SizedBox(height: 12.h),

        // Bus ID Card
        TransportInfoCard(
          title: 'Bus ID',
          value: busId,
          icon: Icons.badge_rounded,
          backgroundColor: AppColor.warningColor.withOpacity(0.05),
          iconColor: AppColor.warningColor,
        ),

        SizedBox(height: 12.h),

        // Monthly Fee Card
        TransportInfoCard(
          title: 'Monthly Fee',
          value: monthlyFee,
          icon: Icons.account_balance_wallet_rounded,
          backgroundColor: AppColor.successColor.withOpacity(0.05),
          iconColor: AppColor.successColor,
        ),
      ],
    );
  }
}
