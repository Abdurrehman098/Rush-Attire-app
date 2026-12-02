import 'package:flutter/material.dart';
import 'package:rush_attire_ecomerce/core/constants/app_colors.dart';
import 'package:rush_attire_ecomerce/core/constants/strings.dart';
import 'package:rush_attire_ecomerce/core/constants/text_style.dart';

class GoogleButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool isLoading;
  const GoogleButton({super.key , required this.onPressed , this.isLoading=false});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      width: double.infinity,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: whiteColor,
          foregroundColor: blackColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(width: 1 ,color: blackColor)
        )
        ),
        onPressed: isLoading ? null : onPressed,
        child:isLoading ? CircularProgressIndicator(color: Colors.blue,) : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
             Image.asset("$iconAssets/googleIcon.png", width: 20,height: 20,),
            SizedBox(width: 5,),
            Text("Login with Google" , style: style14.copyWith(fontWeight: FontWeight.w400,),),

            
            
        
          ],
        ),
      ),

    );
  }
}
