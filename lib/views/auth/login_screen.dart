import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rush_attire_ecomerce/core/constants/app_colors.dart';
import 'package:rush_attire_ecomerce/core/constants/strings.dart';
import 'package:rush_attire_ecomerce/core/constants/text_style.dart';
import 'package:rush_attire_ecomerce/providers/auth_provider.dart';
import 'package:rush_attire_ecomerce/views/auth/forgot_password_screen.dart';
import 'package:rush_attire_ecomerce/views/auth/signup_screen.dart';
import 'package:rush_attire_ecomerce/widgets/custom_button.dart';
import 'package:rush_attire_ecomerce/widgets/custom_text_field.dart';
import 'package:rush_attire_ecomerce/widgets/google_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<MyAuthProvider>(
      builder: (context , provider ,child) {
        return Scaffold(
          body: Padding(
            padding: const EdgeInsets.only(top: 78, left: 24, right: 24),
            child: Form(
              key: provider.globalKey,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
        
                  children: [
                    Text("Login", style: style24.copyWith(color: primaryColor)),
                    Text(
                      "Please login to your account",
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
                      controller: provider.emailController,
                        validator: provider.emailValidator,
                        decoration: authDecoration),
                    SizedBox(height: 12),
                    TextFormField(
                      obscureText: !provider.isPasswordVisibility,
                      controller: provider.passwordController,
                      validator: provider.passwordValidator,
                      decoration: authDecoration.copyWith(
                        hintText: "password",
                        suffixIcon: IconButton(onPressed: (){
                          provider.togglePasswordVisibility();
                        }, icon: Icon(provider.isPasswordVisibility ? Icons.visibility : Icons.visibility_off)),
                      ),
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        InkWell(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context) => ForgotPasswordScreen(),));
                          },
                          child: Text(
                            "forgot password?",
                            style: style11.copyWith(color: secondaryColor),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 30),
                    CustomButton(
                      text: "Login",
                      isLoading: provider.isLoading,
                      onPressed:provider.isLoading ? null : () {
                        if(provider.globalKey.currentState!.validate()){
                          provider.login(provider.emailController.text.trim(), provider.passwordController.text.trim());
                        }
                      },
                    ),
                    SizedBox(height: 30),
                    Center(
                      child: Text(
                        "Or",
                        style: style14.copyWith(
                          fontWeight: FontWeight.w400,
                          color: secondaryColor,
                        ),
                      ),
                    ),
                    SizedBox(height: 30),
                    GoogleButton(
                        isLoading: provider.googleSignInLoading,
                        onPressed:provider.googleSignInLoading ? null : () {
                      provider.continueWithGoogle();
                    }),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account?",
                          style: style12.copyWith(color: secondaryColor),
                        ),
                        SizedBox(width: 5),
                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SignupScreen(),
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
      }
    );
  }
}
