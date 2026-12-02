import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

const Color checkoutFieldColor = Color(0xFFF0EEEC);
const Color checkoutTextColor = Color(0xFF222222);

class CheckoutHeader extends StatelessWidget {
  const CheckoutHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            height: 32,
            width: 32,
            decoration: BoxDecoration(
              color: checkoutFieldColor,
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Icon(
              Icons.arrow_back_ios_new,
              size: 15,
              color: primaryColor,
            ),
          ),
        ),

        const SizedBox(width: 12),

        const Text(
          'Checkout',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: primaryColor,
          ),
        ),
      ],
    );
  }
}

class CheckoutField extends StatelessWidget {
  final String hint;
  final ValueChanged<String> onChanged;
  final TextInputType keyboardType;

  const CheckoutField({
    super.key,
    required this.hint,
    required this.onChanged,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45,
      child: TextFormField(
        keyboardType: keyboardType,
        onChanged: onChanged,
        style: const TextStyle(
          fontSize: 12,
          color: checkoutTextColor,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            fontSize: 11,
            color: Colors.grey,
          ),
          filled: true,
          fillColor: checkoutFieldColor,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 12,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(11),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(11),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(11),
            borderSide: const BorderSide(
              color: primaryColor,
              width: 1,
            ),
          ),
        ),
      ),
    );
  }
}

class CheckoutButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const CheckoutButton({
    super.key,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 47,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class CheckoutSectionTitle extends StatelessWidget {
  final String title;

  const CheckoutSectionTitle(
      this.title, {
        super.key,
      });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: checkoutTextColor,
      ),
    );
  }
}