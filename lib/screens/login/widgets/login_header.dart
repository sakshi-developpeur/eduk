import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
import '../../../app_manager/common/my_text_theme.dart';
import '../../../app_manager/utils/app_color.dart';
import '../../../app_manager/utils/constant.dart';
import '../../../core/value/dimension.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Logo or App Icon
        Container(
          width: 120.w,
          height: 120.w,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: AppColor.primaryGradient,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: AppRadius.all(30),
            boxShadow: [
              BoxShadow(
                color: AppColor.primaryColor.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Padding(
            padding: AppPaddings.all(20),
            child: Image.asset(
              Constant.logo,
              width: 70.w,
              height: 70.w,
              color: Colors.white,
              colorBlendMode: BlendMode.srcIn,
              errorBuilder: (context, error, stackTrace) => Icon(
                Icons.school,
                size: 70.w,
                color: Colors.white,
              ),
            ),
          ),
        ),

        Spacing.h(24),

        // Welcome Text
        Text(
          'Welcome Back!',
          style: MyTextTheme.extraLargeBCB.copyWith(
            fontSize: 28.sp,
            color: AppColor.textPrimary,
          ),
        ),

        Spacing.h(8),

        Text(
          'Sign in to your school account',
          style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textSecondary),
        ),
      ],
    );
  }
}
