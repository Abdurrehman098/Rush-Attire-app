import 'package:flutter/material.dart';
import 'package:rush_attire_ecomerce/core/constants/app_colors.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading ;

  const CustomButton({super.key , this.isLoading = false , required this.text , required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: primaryColor ,foregroundColor: whiteColor),
         onPressed:isLoading ? null : onPressed, child: isLoading ? CircularProgressIndicator() : Text(text),),
    );
  }
}
