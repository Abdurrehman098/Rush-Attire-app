
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:rush_attire_ecomerce/views/auth/login_screen.dart';
import 'package:rush_attire_ecomerce/views/user/root_screen/root_screen.dart';
import '../data/repositories/auth_repository.dart';
import '../main.dart';
import '../widgets/show_msg.dart';

class MyAuthProvider extends ChangeNotifier {
  final AuthRepository repository;

  MyAuthProvider(this.repository);

  // Text Controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool isLoading = false;
  bool googleSignInLoading = false;

  bool isPasswordVisibility = false;

  final globalKey = GlobalKey<FormState>();

  void togglePasswordVisibility() {
    isPasswordVisibility = !isPasswordVisibility;
    notifyListeners();
  }

  // Email Validation
  String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "enter the email";
    } else {
      return null;
    }
  }

  // Password Validation
  String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return "enter your password";
    } else if (value.length < 8) {
      return 'your password must be at least 8 character';
    } else {
      return null;
    }
  }

  // User Name Validation
  String? userNameValidate(String? value) {
    if (value == null || value.isEmpty) {
      return "enter your user name";
    } else if (value.length < 3) {
      return "your name must be at least 3 character";
    } else {
      return null;
    }
  }

  // Google Sign In
  Future<void> continueWithGoogle() async {
    googleSignInLoading = true;
    notifyListeners();

    try {
      await repository.continueWithGoogle();
      Navigator.pushAndRemoveUntil(
        navigatorKey.currentContext!,
        MaterialPageRoute(builder: (context) => RootScreen(),),
            (value) => false,
      );

    } on FirebaseException catch (e) {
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
    try {
      isLoading = true;
      notifyListeners();

      await repository.login(email, password);

      Navigator.pushAndRemoveUntil(
        navigatorKey.currentContext!,
        MaterialPageRoute(builder: (context) => RootScreen(),),
            (value) => false,
      );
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
  Future<void> signUp(
      String name,
      String email,
      String password,
      ) async {
    try {
      isLoading = true;
      notifyListeners();

      await repository.signUp(name, email, password);

      Navigator.pushAndRemoveUntil(
        navigatorKey.currentContext!,
        MaterialPageRoute(builder: (context) => RootScreen(),),
            (value) => false,
      );
    } on FirebaseAuthException catch (e) {
      showMsg(e.message);
    } catch (e) {
      showMsg(e.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Forget Password
  Future<void> forgetPassword(String email) async {
    try {
      isLoading = true;
      notifyListeners();

      await repository.forgetPassword(email);

      showMsg(
        "Password reset email sent. Please check your inbox.",
        false,
      );
    } on FirebaseAuthException catch (e) {
      showMsg(e.message);
    } catch (e) {
      showMsg(e.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      await repository.logout();

      Navigator.pushAndRemoveUntil(navigatorKey.currentContext!, MaterialPageRoute(builder: (context) => LoginScreen(),), (value)=>false);
    } on FirebaseAuthException catch (e) {
      showMsg(e.message);
    } catch (e) {
      showMsg(e.toString());
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
