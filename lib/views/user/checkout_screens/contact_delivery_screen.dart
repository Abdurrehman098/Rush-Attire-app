
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:countrify/countrify.dart';

import '../../../../providers/checkout_provider.dart';
import '../../../core/constants/app_colors.dart';
import 'shipping_payment_screen.dart';

class ContactDeliveryScreen extends StatefulWidget {
  const ContactDeliveryScreen({super.key});

  @override
  State<ContactDeliveryScreen> createState() =>
      _ContactDeliveryScreenState();
}

class _ContactDeliveryScreenState extends State<ContactDeliveryScreen> {
  final _formKey = GlobalKey<FormState>();

  // Common TextFormField
  Widget _field({
    required String hint,
    required TextEditingController controller,
    String? Function(String?)? validator,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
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
        constraints: const BoxConstraints(
          minHeight: 56,
        ),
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
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(11),
          borderSide: const BorderSide(
            color: Colors.red,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(11),
          borderSide: const BorderSide(
            color: Colors.red,
          ),
        ),
        errorStyle: const TextStyle(
          fontSize: 10,
        ),
      ),
    );
  }

  // Express Checkout Button
  Widget _paymentButton(
      CheckoutProvider provider,
      String title,
      Color color,
      ) {
    final isSelected = provider.selectedPaymentMethod == title;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          provider.selectPayment(title);
        },
        child: Container(
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(9),
            border: isSelected
                ? Border.all(
              color: primaryColor,
              width: 2,
            )
                : null,
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  // Express Checkout Section
  Widget _expressCheckout(CheckoutProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Express Checkout',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            _paymentButton(
              provider,
              'EasyPaisa',
              const Color(0xFF00A859),
            ),
            const SizedBox(width: 8),
            _paymentButton(
              provider,
              'JazzCash',
              const Color(0xFFE31837),
            ),
            const SizedBox(width: 8),
            _paymentButton(
              provider,
              'SadaPay',
              Colors.black,
            ),
          ],
        ),
        const SizedBox(height: 14),
        const Text(
          'Or',
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  // Common Dropdown Style
  CountrifyFieldStyle _dropdownStyle(String hint) {
    return CountrifyFieldStyle.defaultStyle().copyWith(
      hintText: hint,
      fillColor: fieldColor,
      focusedFillColor: fieldColor,
      fieldBorderRadius: BorderRadius.circular(11),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 17,
      ),
    );
  }

  // Country Dropdown Theme
  CountryPickerTheme get _countryTheme {
    return CountryPickerTheme.defaultTheme().copyWith(
      readOnlyHintTextStyle: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: Color(0xFF999999),
      ),
    );
  }

  // Heading
  Widget _heading(String title) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 19,
        bottom: 12,
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
      ),
    );
  }

  // Country Dropdown
  Widget _countryField(CheckoutProvider provider) {
    return CountryDropdownField(
      showFlag: false,
      showPhoneCode: false,
      searchEnabled: true,
      pickerMode: CountryPickerMode.bottomSheet,
      style: _dropdownStyle('Country / Region'),
      theme: _countryTheme,
      onChanged: (country) {
        provider.selectCountry(country);
      },
    );
  }

  // State Dropdown
  Widget _stateField(CheckoutProvider provider) {
    return StateDropdownField(
      countryIso2: provider.selectedCountryCode.isEmpty
          ? null
          : provider.selectedCountryCode,
      searchable: false,
      pickerMode: CountryPickerMode.bottomSheet,
      style: _dropdownStyle('State'),
      onChanged: (state) {
        if (state != null) {
          provider.selectState(state);
        }
      },
    );
  }

  // City Dropdown
  Widget _cityField(CheckoutProvider provider) {
    return CityDropdownField(
      stateId: provider.selectedStateId,
      searchable: false,
      showCoordinates: false,
      pickerMode: CountryPickerMode.bottomSheet,
      style: _dropdownStyle('City'),
      onChanged: (city) {
        if (city != null) {
          provider.selectCity(city);
        }
      },
    );
  }

  // Next Button
  void _next(CheckoutProvider provider) {
    final isFormValid =
        _formKey.currentState?.validate() ?? false;

    if (!isFormValid) return;

    if (!provider.validateDeliveryFields()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please select Country, State and City.',
          ),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ShippingPaymentScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CheckoutProvider>();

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
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(15, 8, 15, 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Express Checkout
              _expressCheckout(provider),

              // Contact
              _heading('Contact'),

              _field(
                hint: 'Email or phone number',
                controller: provider.contactController,
                validator: provider.validateContact,
                keyboardType: TextInputType.emailAddress,
              ),

              // Delivery
              _heading('Delivery'),

              _countryField(provider),

              const SizedBox(height: 10),

              _field(
                hint: 'First name',
                controller: provider.firstNameController,
                validator: provider.validateName,
              ),

              const SizedBox(height: 10),

              _field(
                hint: 'Last name',
                controller: provider.lastNameController,
                validator: provider.validateName,
              ),

              const SizedBox(height: 10),

              _field(
                hint: 'Company (optional)',
                controller: provider.companyController,
              ),

              const SizedBox(height: 10),

              _field(
                hint: 'Address',
                controller: provider.addressController,
                validator: provider.validateAddress,
              ),

              const Padding(
                padding: EdgeInsets.only(
                  left: 5,
                  top: 4,
                ),
                child: Text(
                  '+ Add apartment, suite, etc.',
                  style: TextStyle(
                    fontSize: 9,
                    color: Colors.grey,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // State and City
              Row(
                children: [
                  Expanded(
                    child: _stateField(provider),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _cityField(provider),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // Zip Code
              _field(
                hint: 'Zip code',
                controller: provider.zipCodeController,
                validator: provider.validateZip,
                keyboardType: TextInputType.number,
              ),

              const SizedBox(height: 24),

              // Next Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () => _next(provider),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Next',
                    style: TextStyle(
                      fontSize: 14,fontWeight: FontWeight.w500
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}
