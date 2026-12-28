import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:rush_attire_ecomerce/core/constants/app_colors.dart';
import 'package:rush_attire_ecomerce/core/constants/strings.dart';
import 'package:rush_attire_ecomerce/core/constants/text_style.dart';
import 'package:rush_attire_ecomerce/providers/auth_provider.dart';
import 'package:rush_attire_ecomerce/views/auth/login_screen.dart';
import 'package:rush_attire_ecomerce/widgets/custom_button.dart';
import 'package:rush_attire_ecomerce/widgets/google_button.dart';

import '../../widgets/custom_text_field.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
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
                    Text(
                      "Sign Up",
                      style: style24.copyWith(color: primaryColor),
                    ),
                    Text(
                      "Please Sign Up to your account",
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
                      controller: provider.nameController,
                      validator: provider.userNameValidate,
                      decoration: authDecoration.copyWith(hintText: "Name"),
                    ),

                    const SizedBox(height: 12),

                    TextFormField(
                      controller: provider.signupEmailController,
                      validator: provider.emailValidator,
                      keyboardType: TextInputType.emailAddress,
                      decoration: authDecoration,
                    ),

                    const SizedBox(height: 12),

                    TextFormField(
                      controller: provider.passwordController,
                      validator: provider.passwordValidator,
                      obscureText: !provider.isPasswordVisibility,
                      decoration: authDecoration.copyWith(
                        hintText: "password",
                        suffixIcon: IconButton(
                          onPressed: provider.togglePasswordVisibility,
                          icon: Icon(
                            provider.isPasswordVisibility
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: secondaryColor,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    TextFormField(
                      controller: provider.confirmPasswordController,
                      obscureText: !provider.isPasswordVisibility,
                      validator: provider.passwordValidator,
                      decoration: authDecoration.copyWith(
                        hintText: "Confirm Password",
                        suffixIcon: IconButton(
                          onPressed: provider.togglePasswordVisibility,
                          icon: Icon(
                            provider.isPasswordVisibility
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: secondaryColor,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),

                    CustomButton(
                      text: "Sign Up",
                      isLoading: provider.isLoading,
                      onPressed: provider.isLoading
                          ? null
                          : () async {
                              if (_formKey.currentState!.validate()) {
                                await provider.signUp(
                                  provider.nameController.text.trim(),
                                  provider.signupEmailController.text.trim(),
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
                          "Already have an account?",
                          style: style12.copyWith(color: secondaryColor),
                        ),
                        const SizedBox(width: 5),
                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginScreen(),
                              ),
                            );
                          },
                          child: Text(
                            "Login",
                            style: style14.copyWith(color: primaryColor),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),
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
