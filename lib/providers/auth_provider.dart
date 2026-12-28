import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:rush_attire_ecomerce/views/auth/login_screen.dart';
import 'package:rush_attire_ecomerce/views/user/root_screen/root_screen.dart';

import '../data/repositories/auth_repository.dart';
import '../main.dart';
import '../widgets/show_msg.dart';

class MyAuthProvider extends ChangeNotifier {
  final AuthRepository repository;

  MyAuthProvider(this.repository);

  final TextEditingController nameController = TextEditingController();

  final TextEditingController loginEmailController = TextEditingController();

  final TextEditingController signupEmailController = TextEditingController();

  final TextEditingController forgotPasswordEmailController =
      TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final TextEditingController confirmPasswordController =
      TextEditingController();

  // Loading States
  bool isLoading = false;
  bool googleSignInLoading = false;
  bool isPasswordVisibility = false;

  final globalKey = GlobalKey<FormState>();

  // Password Visibility
  void togglePasswordVisibility() {
    isPasswordVisibility = !isPasswordVisibility;
    notifyListeners();
  }

  // Email Validator
  String? emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Enter the email';
    }

    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value.trim())) {
      return 'Enter a valid email';
    }

    return null;
  }

  // Password Validator
  String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Enter your password';
    }

    if (value.length < 8) {
      return 'Your password must be at least 8 characters';
    }

    return null;
  }

  // Name Validator
  String? userNameValidate(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Enter your user name';
    }

    if (value.trim().length < 3) {
      return 'Your name must be at least 3 characters';
    }

    return null;
  }

  // Clear Email Fields
  void clearEmailFields() {
    loginEmailController.clear();
    signupEmailController.clear();
    forgotPasswordEmailController.clear();
  }

  // Google Login
  Future<void> continueWithGoogle() async {
    if (googleSignInLoading) return;

    googleSignInLoading = true;
    notifyListeners();

    try {
      await repository.continueWithGoogle();

      final context = navigatorKey.currentContext;

      if (context != null) {
        Navigator.pushAndRemoveUntil(
          navigatorKey.currentContext!,
          MaterialPageRoute(builder: (context) => const RootScreen()),
          (value) => false,
        );
      }
    } on FirebaseAuthException catch (e) {
      showMsg(e.message);
    } catch (e) {
      showMsg(e.toString());
    } finally {
      googleSignInLoading = false;
      notifyListeners();
    }
  }

  // Login
  Future<void> login(String email, String password) async {
    if (isLoading) return;

    isLoading = true;
    notifyListeners();

    try {
      await repository.login(email, password);

      final context = navigatorKey.currentContext;

      if (context != null) {
        Navigator.pushAndRemoveUntil(
            navigatorKey.currentContext!,
          MaterialPageRoute(builder: (context) => const RootScreen()),
          (value) => false,
        );
      }
    } on FirebaseAuthException catch (e) {
      showMsg(e.message);
    } catch (e) {
      showMsg(e.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Signup
  Future<void> signUp(String name, String email, String password) async {
    if (isLoading) return;

    isLoading = true;
    notifyListeners();

    try {
      await repository.signUp(name, email, password);

      final context = navigatorKey.currentContext;

      if (context != null) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const RootScreen()),
          (value) => false,
        );
      }
    } on FirebaseAuthException catch (e) {
      showMsg(e.message);
    } catch (e) {
      showMsg(e.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Forgot Password
  Future<void> forgetPassword(String email) async {
    if (isLoading) return;

    isLoading = true;
    notifyListeners();

    try {
      await repository.forgetPassword(email.trim());

      showMsg('Password reset email sent. Please check your inbox.', false);
    } on FirebaseAuthException catch (e) {
      showMsg(e.message);
    } catch (e) {
      showMsg(e.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Change Password
  Future<String?> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      await repository.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
      );

      return null;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'wrong-password':
        case 'invalid-credential':
          return 'Current password is incorrect.';

        case 'weak-password':
          return 'Please choose a stronger password.';

        case 'requires-recent-login':
          return 'Please login again and try.';

        case 'too-many-requests':
          return 'Too many attempts. Please try again later.';

        case 'network-request-failed':
          return 'Please check your internet connection.';

        case 'user-disabled':
          return 'Your account has been disabled.';

        case 'user-not-found':
          return 'Please login again.';

        case 'provider-not-supported':
          return 'Your account does not use email/password login.';

        default:
          return e.message ?? 'Unable to change password.';
      }
    } catch (e) {
      return 'Something went wrong. Please try again.';
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      await repository.logout();

      // Clear Email Fields
      clearEmailFields();

      // Clear Other Fields
      nameController.clear();
      passwordController.clear();
      confirmPasswordController.clear();

      final context = navigatorKey.currentContext;

      if (context != null) {
        Navigator.pushAndRemoveUntil(
          navigatorKey.currentContext!,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
          (value) => false,
        );
      }
    } on FirebaseAuthException catch (e) {
      showMsg(e.message);
    } catch (e) {
      showMsg(e.toString());
    }
  }

  @override
  void dispose() {
    nameController.dispose();

    loginEmailController.dispose();
    signupEmailController.dispose();
    forgotPasswordEmailController.dispose();

    passwordController.dispose();
    confirmPasswordController.dispose();

    super.dispose();
  }
}
