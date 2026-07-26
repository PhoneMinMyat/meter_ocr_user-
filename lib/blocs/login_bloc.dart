import 'package:flutter/material.dart';
import 'package:meter_user/view/pages/navigation_page.dart';
import 'package:meter_user/view/pages/register_page.dart';

class LoginBloc extends ChangeNotifier {
  // State variables
  String emailOrId = '';
  String password = '';
  bool isPasswordObscured = true;
  bool isLoading = false;
  bool isDisposed = false;

  final TextEditingController idController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  LoginBloc() {
    idController.addListener(() {
      emailOrId = idController.text;
      _notifySafely();
    });
    passwordController.addListener(() {
      password = passwordController.text;
      _notifySafely();
    });
  }

  void onTapVisibility() {
    isPasswordObscured = !isPasswordObscured;
    _notifySafely();
  }

  void onTapSignIn(BuildContext context) {
    isLoading = true;
    _notifySafely();

    // Simulate async sign-in task then navigate to NavigationPage
    Future.delayed(const Duration(milliseconds: 800), () {
      isLoading = false;
      _notifySafely();
      if (context.mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const NavigationPage()),
        );
      }
    });
  }

  void onTapWorkforceLogin() {
    // Handle workforce login action
  }

  void onTapForgotPassword() {
    // Handle forgot password action
  }

  void onTapRegisterNow(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RegisterPage()),
    );
  }

  void _notifySafely() {
    if (!isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    isDisposed = true;
    idController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
