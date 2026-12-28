import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:rush_attire_ecomerce/core/constants/app_colors.dart';
import 'package:rush_attire_ecomerce/core/constants/strings.dart';
import 'package:rush_attire_ecomerce/core/constants/text_style.dart';
import 'package:rush_attire_ecomerce/providers/auth_provider.dart';
import 'package:rush_attire_ecomerce/views/auth/forgot_password_screen.dart';
import 'package:rush_attire_ecomerce/views/auth/signup_screen.dart';
import 'package:rush_attire_ecomerce/widgets/custom_button.dart';
import 'package:rush_attire_ecomerce/widgets/google_button.dart';

import '../../widgets/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Consumer<MyAuthProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          body: Padding(
            padding: const EdgeInsets.only(top: 78, left: 24, right: 24),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Login", style: style24.copyWith(color: primaryColor)),
                    Text(
                      "Please login to your account",
                      style: style12.copyWith(color: secondaryColor),
                    ),
                    const SizedBox(height: 40),

                    Center(
                      child: Image.asset(
                        "$staticAssets/logo.png",
                        width: 220,
                        height: 54,
                        color: primaryColor,
                      ),
                    ),

                    const SizedBox(height: 60),

                    TextFormField(
                      controller: provider.loginEmailController,
                      validator: provider.emailValidator,
                      keyboardType: TextInputType.emailAddress,
                      decoration: authDecoration,
                    ),

                    const SizedBox(height: 12),

                    TextFormField(
                      obscureText: !provider.isPasswordVisibility,
                      controller: provider.passwordController,
                      validator: provider.passwordValidator,
                      decoration: authDecoration.copyWith(
                        hintText: "password",
                        suffixIcon: IconButton(
                          onPressed: provider.togglePasswordVisibility,
                          icon: Icon(
                            provider.isPasswordVisibility
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const ForgotPasswordScreen(),
                              ),
                            );
                          },
                          child: Text(
                            "forgot password?",
                            style: style11.copyWith(color: secondaryColor),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    CustomButton(
                      text: "Login",
                      isLoading: provider.isLoading,
                      onPressed: provider.isLoading
                          ? null
                          : () async {
                              if (_formKey.currentState!.validate()) {
                                await provider.login(
                                  provider.loginEmailController.text.trim(),
                                  provider.passwordController.text.trim(),
                                );
                              }
                            },
                    ),

                    const SizedBox(height: 30),

                    Center(
                      child: Text(
                        "Or",
                        style: style14.copyWith(
                          fontWeight: FontWeight.w400,
                          color: secondaryColor,
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    GoogleButton(
                      isLoading: provider.googleSignInLoading,
                      onPressed: provider.googleSignInLoading
                          ? null
                          : () {
                              provider.continueWithGoogle();
                            },
                    ),

                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account?",
                          style: style12.copyWith(color: secondaryColor),
                        ),
                        const SizedBox(width: 5),
                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SignupScreen(),
                              ),
                            );
                          },
                          child: Text(
                            "Sign Up",
                            style: style14.copyWith(color: primaryColor),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
