import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../app_manager/loading_widget.dart';
import '../../../app_manager/utils/app_color.dart';
import '../../../core/base/baseController.dart';
import '../../../core/value/dimension.dart';
import 'login_controller.dart';
import 'widgets/login_background.dart';
import 'widgets/login_header.dart';
import 'widgets/login_form.dart';

class LoginView extends BasePage<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LoginBackground(
        child: SafeArea(
          child: GetBuilder<LoginController>(
            builder: (controller) {
              if (controller.isLoading) {
                return const LoadingWidget();
              }

              return SingleChildScrollView(
                padding: AppPaddings.all(24),
                child: Column(
                  children: [
                    // Top spacing
                    Spacing.h(40),

                    // Login Header
                    const LoginHeader(),

                    Spacing.h(48),

                    // Login Form Card
                    Container(
                      width: double.infinity,
                      padding: AppPaddings.all(24),
                      decoration: BoxDecoration(
                        color: AppColor.surfaceColor,
                        borderRadius: AppRadius.all(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColor.shadowColor,
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: const LoginForm(),
                    ),

                    Spacing.h(32),

                    // Footer
                    _buildFooter(),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Column(
      children: [
        // School branding
        Container(
          padding: AppPaddings.all(16),
          decoration: BoxDecoration(
            color: AppColor.primaryContainer,
            borderRadius: AppRadius.all(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.school_rounded,
                color: AppColor.primaryColor,
                size: 20.w,
              ),
              Spacing.w(8),
              Text(
                'School Management System',
                style: TextStyle(
                  color: AppColor.primaryColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),

        Spacing.h(16),

        // Version info
        Text(
          'Version 1.0.0',
          style: TextStyle(color: AppColor.textTertiary, fontSize: 12.sp),
        ),
      ],
    );
  }
}
