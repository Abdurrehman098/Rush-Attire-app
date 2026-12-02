import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rush_attire_ecomerce/providers/auth_provider.dart';
import 'package:rush_attire_ecomerce/views/auth/login_screen.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/strings.dart';
import '../../core/constants/text_style.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/google_button.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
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
                    Text("Sign Up", style: style24.copyWith(color: primaryColor)),
                    Text(
                      "Please Sign Up to your account",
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
                        validator: provider.userNameValidate,
                        controller: provider.nameController,
                        decoration: authDecoration.copyWith(hintText: "Name")),
                    SizedBox(height: 12,),
                    TextFormField(
                        validator: provider.emailValidator,
                        controller: provider.emailController,
                        decoration: authDecoration),
                    SizedBox(height: 12),
                    TextFormField(
                      validator: provider.passwordValidator,
                      controller: provider.passwordController,
                      obscureText: !provider.isPasswordVisibility,
                      decoration: authDecoration.copyWith(
                        hintText: "password",
                        suffixIcon:IconButton(onPressed: (){
                          provider.togglePasswordVisibility();
                        }, icon: Icon(provider.isPasswordVisibility ? Icons.visibility : Icons.visibility_off, color: secondaryColor,)),
                      ),
                    ),
                    SizedBox(height: 12,),
                    TextFormField(
                      obscureText: !provider.isPasswordVisibility,
                      validator: provider.passwordValidator,
                      controller: provider.confirmPasswordController,
                      decoration: authDecoration.copyWith(
                        hintText: "Confirm Password",
                        suffixIcon:IconButton(onPressed: (){
                          provider.togglePasswordVisibility();
                        }, icon: Icon(provider.isPasswordVisibility ? Icons.visibility : Icons.visibility_off, color: secondaryColor,)),
                      ),
                    ),

                    SizedBox(height: 40),
                    CustomButton(text: "Sign Up",
                        isLoading: provider.isLoading,
                        onPressed:provider.isLoading ? null: (){
                      if(provider.globalKey.currentState!.validate()){
                        provider.signUp(provider.nameController.text.trim(), provider.emailController.text.trim(), provider.passwordController.text.trim());

                      }
                    }),
                    SizedBox(height: 30,),
                    Center(child: Text("Or" ,style: style14.copyWith(fontWeight: FontWeight.w400, color: secondaryColor),)),
                    SizedBox(height: 30,),
                    GoogleButton(
                      isLoading: provider.googleSignInLoading,
                        onPressed:provider.googleSignInLoading ? null : (){
                      provider.continueWithGoogle();

                    }),
                    SizedBox(height: 20,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Already have an account?",style: style12.copyWith(color: secondaryColor),),
                        SizedBox(width: 5,),
                        InkWell(
                            onTap: (){
                              Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
                            },
                            child: Text("Login" , style: style14.copyWith(color: primaryColor),)),
                      ],
                    ),
                    SizedBox(height: 30,),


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
