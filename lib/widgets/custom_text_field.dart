import 'package:flutter/material.dart';
import 'package:rush_attire_ecomerce/core/constants/app_colors.dart';

final authDecoration = InputDecoration(
  fillColor: primaryColor.withValues(alpha: 0.15),
  filled: true,
  hintStyle: TextStyle(color: secondaryColor, fontSize: 14 , fontWeight: FontWeight.w400),
  hintText: "Email Address",
  border: const OutlineInputBorder(

    borderRadius: BorderRadius.all(Radius.circular(16)),
    borderSide: BorderSide(color: Colors.transparent),
  ),
  enabledBorder: const OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(16)),
    borderSide: BorderSide(color: Colors.transparent),
  ),
  focusedBorder: const OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(16)),
    borderSide: BorderSide(width: 3, color: Colors.transparent),

  ),
  errorBorder: const OutlineInputBorder(
    borderSide: BorderSide(color: Colors.red),
    borderRadius: BorderRadius.all(Radius.circular(16)),
  ),


);