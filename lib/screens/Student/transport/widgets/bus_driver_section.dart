import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import 'transport_info_card.dart';

class BusDriverSection extends StatelessWidget {
  final String busNumber;
  final String driverName;
  final String driverContact;

  const BusDriverSection({
    Key? key,
    required this.busNumber,
    required this.driverName,
    required this.driverContact,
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
                color: AppColor.successColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Icon(
                Icons.directions_bus_rounded,
                size: 16.sp,
                color: AppColor.successColor,
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                'Bus & Driver Details',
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

        // Bus Number Card
        TransportInfoCard(
          title: 'Bus Number',
          value: busNumber,
          icon: Icons.confirmation_number_rounded,
          backgroundColor: AppColor.primaryColor.withOpacity(0.05),
          iconColor: AppColor.primaryColor,
        ),

        SizedBox(height: 12.h),

        // Driver Name Card
        TransportInfoCard(
          title: 'Driver Name',
          value: driverName,
          icon: Icons.person_rounded,
          backgroundColor: AppColor.successColor.withOpacity(0.05),
          iconColor: AppColor.successColor,
        ),

        SizedBox(height: 12.h),

        // Driver Contact Card
        TransportInfoCard(
          title: 'Driver Contact',
          value: driverContact,
          icon: Icons.phone_rounded,
          backgroundColor: AppColor.secondaryColor.withOpacity(0.05),
          iconColor: AppColor.secondaryColor,
        ),
      ],
    );
  }
}
