import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/my_text_field.dart';
import 'package:venture_edu_pro/core/routes/app_routes.dart';
import '../../../app_manager/common/my_text_theme.dart';
import '../../../app_manager/utils/app_color.dart';
import '../../../core/value/dimension.dart';
import '../login_controller.dart';
import 'custom_button.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginController>(
      builder: (controller) {
        return Form(
          key: controller.formKey,
          child: Column(
            children: [
              // Email Field
              MyTextField(
                labelText: 'Email Address',
                // hintText: 'Enter your email',
                prefixIcon: Icon(Icons.email_outlined),
                controller: controller.emailController,
                keyboardType: TextInputType.emailAddress,
                validator: controller.validateEmail,
              ),

              Spacing.h(20),

              // Password Field
              MyTextField(
                labelText: 'Password',
                // hintText: 'Enter your password',
                prefixIcon: Icon(Icons.lock_outline),
                controller: controller.passwordController,
                isPasswordField: true,
                validator: controller.validatePassword,
              ),

              Spacing.h(16),

              // Forgot Password
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    'Forgot Password?',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.primaryColor,
                    ),
                  ),
                ),
              ),

              Spacing.h(24),

              // Login Button
              CustomButton(
                text: 'Sign In',
                onPressed: controller.login,
                isLoading: controller.isLoading,
                icon: Icons.login,
              ),

              Spacing.h(24),

              // Divider
              Row(
                children: [
                  Expanded(
                    child: Divider(color: AppColor.dividerColor, thickness: 1),
                  ),
                  Padding(
                    padding: AppPaddings.symmetric(h: 16),
                    child: Text(
                      'OR',
                      style: MyTextTheme.smallBCN.copyWith(
                        color: AppColor.textTertiary,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Divider(color: AppColor.dividerColor, thickness: 1),
                  ),
                ],
              ),

              Spacing.h(24),

              // Sign Up Link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account? ",
                    style: MyTextTheme.mediumBCN.copyWith(
                      color: AppColor.textSecondary,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      controller.pushRoute(AppRoutes.signUp);
                    },
                    child: Text(
                      'Sign Up',
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: AppColor.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
