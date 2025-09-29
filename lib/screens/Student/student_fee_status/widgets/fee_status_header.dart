import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';

class FeeStatusHeader extends StatelessWidget {
  final String studentName;
  final String studentClass;
  final String status;
  final Color statusColor;

  const FeeStatusHeader({
    super.key,
    required this.studentName,
    required this.studentClass,
    required this.status,
    required this.statusColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColor.primaryColor,
            AppColor.primaryColor.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: AppRadius.all(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.primaryColor.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.account_balance_wallet_rounded,
                color: Colors.white,
                size: 28.w,
              ),
              Spacing.w(12),
              Text(
                'Fee Status',
                style: MyTextTheme.largeBCB.copyWith(color: Colors.white),
              ),
            ],
          ),

          Spacing.h(16),

          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      studentName,
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    Spacing.h(4),
                    Text(
                      'Class: $studentClass',
                      style: MyTextTheme.smallBCN.copyWith(
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: AppPaddings.symmetric(h: 12, v: 6),
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: AppRadius.all(12),
                ),
                child: Text(
                  status,
                  style: MyTextTheme.smallBCB.copyWith(color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
