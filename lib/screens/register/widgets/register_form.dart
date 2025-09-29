import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/app_manager/my_text_field.dart';
import '../../../app_manager/common/my_text_theme.dart';
import '../../../app_manager/utils/app_color.dart';
import '../../../core/value/dimension.dart';
import '../register_controller.dart';
import 'role_selection_widget.dart';
import 'custom_button.dart';

class RegisterForm extends StatelessWidget {
  const RegisterForm({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<RegisterController>(
      builder: (controller) {
        return Form(
          key: controller.formKey,
          child: Column(
            children: [
              // Name Field
              MyTextField(
                labelText: 'Full Name',
                hintText: 'Enter your full name',
                prefixIcon: Icon(Icons.person_outline),
                controller: controller.nameController,
                validator: controller.validateName,
              ),

              Spacing.h(20),

              // Email Field
              MyTextField(
                labelText: 'Email Address',
                hintText: 'Enter your email',
                prefixIcon: Icon(Icons.email_outlined),
                controller: controller.emailController,
                keyboardType: TextInputType.emailAddress,
                validator: controller.validateEmail,
              ),

              Spacing.h(20),

              // Contact Field
              MyTextField(
                labelText: 'Contact Number',
                hintText: 'Enter your contact number',
                prefixIcon: Icon(Icons.phone_outlined),
                controller: controller.contactController,
                keyboardType: TextInputType.phone,
                validator: controller.validateContact,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(10),
                ],
              ),

              Spacing.h(20),

              // Password Field
              MyTextField(
                labelText: 'Password',
                hintText: 'Enter your password',
                prefixIcon: Icon(Icons.lock_outline),
                controller: controller.passwordController,
                isPasswordField: true,
                validator: controller.validatePassword,
              ),

              Spacing.h(20),

              // Confirm Password Field
              MyTextField(
                labelText: 'Confirm Password',
                hintText: 'Confirm your password',
                prefixIcon: Icon(Icons.lock_outline),
                controller: controller.confirmPasswordController,
                isPasswordField: true,
                validator: controller.validateConfirmPassword,
              ),

              Spacing.h(24),

              // Role Selection
              RoleSelectionWidget(
                selectedRole: controller.selectedRole,
                onRoleChanged: controller.updateSelectedRole,
              ),

              Spacing.h(32),

              // Register Button
              CustomButton(
                text: 'Create Account',
                onPressed: controller.register,
                isLoading: controller.isLoading,
                icon: Icons.person_add,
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

              // Login Link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account? ",
                    style: MyTextTheme.mediumBCN.copyWith(
                      color: AppColor.textSecondary,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Get.back();
                    },
                    child: Text(
                      'Sign In',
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
