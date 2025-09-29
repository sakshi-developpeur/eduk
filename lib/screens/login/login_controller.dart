import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:venture_edu_pro/core/base/baseController.dart';
import 'package:venture_edu_pro/screens/login/login_service.dart';

class LoginController extends BaseController {
  // Form key for validation
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Text controllers
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Login service
  late LoginService _loginService;

  @override
  void onInit() {
    super.onInit();
    _loginService = LoginService();
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  // Email validation
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }

    if (!GetUtils.isEmail(value)) {
      return 'Please enter a valid email address';
    }

    return null;
  }

  // Password validation
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }

    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }

    return null;
  }

  // Login method
  Future<void> login() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    try {
      setLoadingState(true);
      update(); // Update UI

      final result = await _loginService.login(
        emailController.text.trim(),
        passwordController.text,
      );

      if (result) {
        // Login successful - navigation will be handled by the service
        showSuccessMessage(message: 'Login successful!');
      }
    } catch (e) {
      showErrorMessage(message: 'An error occurred. Please try again.');
    } finally {
      setLoadingState(false);
      update(); // Update UI
    }
  }

  // Clear form
  void clearForm() {
    emailController.clear();
    passwordController.clear();
    update();
  }
}
