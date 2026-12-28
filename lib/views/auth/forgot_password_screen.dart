import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:rush_attire_ecomerce/providers/auth_provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/strings.dart';
import '../../core/constants/text_style.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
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
                      "Reset Password",
                      style: style24.copyWith(color: primaryColor),
                    ),
                    Text(
                      "Please enter your email to reset your password",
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
                      controller: provider.forgotPasswordEmailController,
                      validator: provider.emailValidator,
                      keyboardType: TextInputType.emailAddress,
                      decoration: authDecoration,
                    ),

                    const SizedBox(height: 30),

                    CustomButton(
                      text: "Reset Password",
                      isLoading: provider.isLoading,
                      onPressed: provider.isLoading
                          ? null
                          : () async {
                              if (_formKey.currentState!.validate()) {
                                await provider.forgetPassword(
                                  provider.forgotPasswordEmailController.text
                                      .trim(),
                                );
                              }
                            },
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
