import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../app_manager/loading_widget.dart';
import '../../app_manager/utils/app_color.dart';
import '../../core/base/baseController.dart';
import '../../core/value/dimension.dart';
import 'register_controller.dart';
import 'widgets/register_background.dart';
import 'widgets/register_header.dart';
import 'widgets/register_form.dart';

class RegisterView extends BasePage<RegisterController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RegisterBackground(
        child: SafeArea(
          child: GetBuilder<RegisterController>(
            builder: (controller) {
              if (controller.isLoading) {
                return const LoadingWidget();
              }

              return SingleChildScrollView(
                padding: AppPaddings.all(24),
                child: Column(
                  children: [
                    // Top spacing
                    Spacing.h(20),

                    // Register Header
                    const RegisterHeader(),

                    Spacing.h(32),

                    // Register Form Card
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
                      child: const RegisterForm(),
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
            color: AppColor.secondaryContainer,
            borderRadius: AppRadius.all(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.school_rounded,
                color: AppColor.secondaryColor,
                size: 20.w,
              ),
              Spacing.w(8),
              Text(
                'School Management System',
                style: TextStyle(
                  color: AppColor.secondaryColor,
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
