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
  @override
  Widget build(BuildContext context) {
    return Consumer<MyAuthProvider>(
      builder: (context , provider ,child) {
        return Scaffold(
          body: Padding(
            padding: const EdgeInsets.only(top: 78, left: 24, right: 24),
            child: Form(
              key:provider.globalKey ,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text("Reset Password", style: style24.copyWith(color: primaryColor)),
                    Text(
                      "Please enter your email to reset your password",
                      style: style12.copyWith(color: secondaryColor),
                    ),
                    SizedBox(height: 40),
                    Center(
                      child: Image.asset(
                        "$staticAssets/logo.png",
                        width: 220,
                        height: 54,
                        color: primaryColor,
                      ),
                    ),
                    SizedBox(height: 60),
                    TextFormField(
                      validator: provider.emailValidator,
                        controller: provider.emailController,
                        decoration: authDecoration),

                    SizedBox(height: 30),
                    CustomButton(
                      text: "Reset Password",
                      isLoading: provider.isLoading,
                      onPressed:provider.isLoading ? null : () {

                        if(provider.globalKey.currentState!.validate()){
                          provider.logout();
                          Navigator.pop(context);
                        }

                      },
                    ),


                  ],
                ),
              ),
            ),
          ),
        );
      }
    );
  }
}
