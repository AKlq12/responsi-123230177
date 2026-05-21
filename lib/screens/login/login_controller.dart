import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../services/auth_service.dart';
import '../../routes/app_routes.dart';

class LoginController extends GetxController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  final authService = Get.find<AuthService>();

  void login() async {
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      _showSnackBar('Username dan password tidak boleh kosong', isError: true);
      return;
    }

    final success = await authService.login(username, password);

    if (success) {
      _showSnackBar('Login berhasil! Selamat datang.', isError: false);
      // Navigate to HOME (which shows CharactersView/Character View)
      Get.offAllNamed(Routes.HOME);
    } else {
      _showSnackBar('Username atau password salah', isError: true);
    }
  }

  void _showSnackBar(String message, {required bool isError}) {
    final context = Get.context;
    if (context != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: isError ? Colors.red : Colors.green,
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
