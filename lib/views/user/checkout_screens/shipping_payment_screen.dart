
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../providers/checkout_provider.dart';
import '../../../core/constants/app_colors.dart';

class ShippingPaymentScreen extends StatelessWidget {
  const ShippingPaymentScreen({super.key});

  // Common TextFormField
  Widget _field({
    required String hint,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(
        fontSize: 12,
        color: Colors.black87,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Color(0xFF999999),
        ),
        filled: true,
        fillColor: fieldColor,
        isDense: true,
        constraints: const BoxConstraints(minHeight: 56),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 17,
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
    );
  }

  // Section Heading
  Widget _heading(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
    );
  }

  // Contact and Address Summary
  Widget _addressSummary(
      String contact,
      String address,
      ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 13,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.grey.shade300,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.phone,
                size: 12,
                color: Colors.black,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  contact.isEmpty ? 'No contact added' : contact,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          Divider(
            color: Colors.grey.shade300,
            height: 1,
          ),

          const SizedBox(height: 10),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.location_on,
                size: 13,
                color: Colors.black,
              ),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  address.isEmpty ? 'No address added' : address,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Colors.black,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Shipping Method
  Widget _shippingMethod() {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: fieldColor,
        borderRadius: BorderRadius.circular(11),
      ),
      child: const Row(
        children: [
          Expanded(
            child: Text(
              'Free Shipping',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            'Free',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // Payment Option
  Widget _paymentOption(
      CheckoutProvider provider,
      String method,
      Color color,
      ) {
    final isSelected = provider.selectedPaymentMethod == method;

    return GestureDetector(
      onTap: () {
        provider.selectPayment(method);
      },
      child: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: fieldColor,
          borderRadius: BorderRadius.circular(11),
          border: isSelected
              ? Border.all(
            color: primaryColor,
            width: 1,
          )
              : null,
        ),
        child: Row(
          children: [
            Icon(
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              size: 17,
              color: isSelected ? primaryColor : Colors.grey,
            ),

            const SizedBox(width: 10),

            Expanded(
              child: Text(
                method,
                style: const TextStyle(
                  fontSize: 11,
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            Text(
              method,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Place Order
  Future<void> _placeOrder(
      BuildContext context,
      CheckoutProvider provider,
      ) async {
    final phoneError = provider.validatePaymentPhone(
      provider.paymentPhoneController.text,
    );

    if (phoneError != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(phoneError),
        ),
      );
      return;
    }

    final success = await provider.placeOrder();

    if (!context.mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Order placed successfully'),
        ),
      );

      Navigator.popUntil(
        context,
            (route) => route.isFirst,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Unable to place order. Please try again.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CheckoutProvider>();

    final address = [
      provider.firstNameController.text,
      provider.lastNameController.text,
      provider.addressController.text,
      provider.selectedCity,
      provider.selectedState,
      provider.selectedCountry,
      provider.zipCodeController.text,
    ].where((value) => value.trim().isNotEmpty).join(', ');

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.arrow_back_ios_new,
            size: 18,
            color: Colors.black54,
          ),
        ),
        title: const Text(
          'Checkout',
          style: TextStyle(
            color: primaryColor,
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(15, 8, 15, 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Contact and Address
            _addressSummary(
              provider.contactController.text,
              address,
            ),

            const SizedBox(height: 22),

            // Shipping Method
            _heading('Shipping Method'),

            const SizedBox(height: 11),

            _shippingMethod(),

            const SizedBox(height: 22),

            // Payment
            _heading('Payment'),

            const SizedBox(height: 5),

            const Text(
              'All transactions are secured and encrypted.',
              style: TextStyle(
                fontSize: 9,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 12),

            // EasyPaisa
            _paymentOption(
              provider,
              'EasyPaisa',
              const Color(0xFF00A859),
            ),

            const SizedBox(height: 8),

            // JazzCash
            _paymentOption(
              provider,
              'JazzCash',
              const Color(0xFFE31837),
            ),

            const SizedBox(height: 8),

            // SadaPay
            _paymentOption(
              provider,
              'SadaPay',
              Colors.black,
            ),

            const SizedBox(height: 18),

            // Phone Number
            const Text(
              'Payment account phone number',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 9),

            _field(
              hint: '03xx-xxxxxxx',
              controller: provider.paymentPhoneController,
              keyboardType: TextInputType.phone,
            ),

            const SizedBox(height: 12),

            // Billing Address
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              visualDensity: VisualDensity.compact,
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: primaryColor,
              value: provider.sameBillingAddress,
              onChanged: (value) {
                provider.changeBillingAddress(value ?? false);
              },
              title: const Text(
                'Use shipping address as billing address',
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey,
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Pay Now Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: provider.isLoading
                    ? null
                    : () => _placeOrder(context, provider),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.grey,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: provider.isLoading
                    ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
                    : const Text(
                  'Pay now',
                  style: TextStyle(fontSize: 14 , fontWeight: FontWeight.w500),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
