
import 'package:flutter/material.dart';
import 'package:countrify/countrify.dart';

import '../data/model/checkout_model.dart';
import '../data/repositories/checkout_repository.dart';

class CheckoutProvider extends ChangeNotifier {
  final CheckoutRepository repository;

  CheckoutProvider(this.repository);

  // Text controllers
  final contactController = TextEditingController();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final companyController = TextEditingController();
  final addressController = TextEditingController();
  final zipCodeController = TextEditingController();
  final paymentPhoneController = TextEditingController();

  // Country, State and City
  String selectedCountry = '';
  String selectedCountryCode = '';

  String selectedState = '';
  int? selectedStateId;

  String selectedCity = '';

  // Payment
  String selectedPaymentMethod = 'EasyPaisa';
  String shippingMethod = 'Free Shipping';

  final List<String> paymentMethods = [
    'EasyPaisa',
    'JazzCash',
    'SadaPay',
  ];

  bool sameBillingAddress = true;
  bool isLoading = false;

  // Country selection
  void selectCountry(Country country) {
    selectedCountry = country.name;
    selectedCountryCode = country.alpha2Code;

    selectedState = '';
    selectedStateId = null;
    selectedCity = '';

    notifyListeners();
  }

  // State selection
  void selectState(CountryState state) {
    selectedState = state.name;
    selectedStateId = state.id;

    selectedCity = '';

    notifyListeners();
  }

  // City selection
  void selectCity(City city) {
    selectedCity = city.name;
    notifyListeners();
  }

  // Payment selection
  void selectPayment(String method) {
    selectedPaymentMethod = method;
    notifyListeners();
  }

  // Billing address
  void changeBillingAddress(bool value) {
    sameBillingAddress = value;
    notifyListeners();
  }

  // Contact validation
  String? validateContact(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email or phone is required';
    }

    final input = value.trim();

    if (input.contains('@')) {
      final emailRegex = RegExp(
        r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
      );

      if (!emailRegex.hasMatch(input)) {
        return 'Enter a valid email';
      }
    } else {
      final phone = input.replaceAll(
        RegExp(r'[\s\-+]'),
        '',
      );

      if (!RegExp(r'^\d{10,15}$').hasMatch(phone)) {
        return 'Enter a valid phone number';
      }
    }

    return null;
  }

  // Name validation
  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }

    return null;
  }

  // Address validation
  String? validateAddress(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Address is required';
    }

    return null;
  }

  // Zip validation
  String? validateZip(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Zip code is required';
    }

    if (value.trim().length < 4) {
      return 'Enter a valid zip code';
    }

    return null;
  }

  // Payment phone validation
  String? validatePaymentPhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone number is required';
    }

    final phone = value.replaceAll(
      RegExp(r'[\s\-+]'),
      '',
    );

    if (!RegExp(r'^\d{10,15}$').hasMatch(phone)) {
      return 'Enter a valid phone number';
    }

    return null;
  }

  // Delivery dropdown validation
  bool validateDeliveryFields() {
    return selectedCountry.isNotEmpty &&
        selectedCountryCode.isNotEmpty &&
        selectedState.isNotEmpty &&
        selectedStateId != null &&
        selectedCity.isNotEmpty;
  }

  // Place order
  Future<bool> placeOrder() async {
    if (isLoading) return false;

    if (validatePaymentPhone(paymentPhoneController.text) != null) {
      return false;
    }

    try {
      isLoading = true;
      notifyListeners();

      final order = CheckoutModel(
        contact: contactController.text.trim(),
        country: selectedCountry,
        countryCode: selectedCountryCode,
        state: selectedState,
        city: selectedCity,
        firstName: firstNameController.text.trim(),
        lastName: lastNameController.text.trim(),
        company: companyController.text.trim(),
        address: addressController.text.trim(),
        zipCode: zipCodeController.text.trim(),
        shippingMethod: shippingMethod,
        paymentMethod: selectedPaymentMethod,
        paymentPhone: paymentPhoneController.text.trim(),
        sameBillingAddress: sameBillingAddress,
        createdAt: DateTime.now(),
      );

      await repository.placeOrder(order);

      return true;
    } catch (e) {
      debugPrint('Order Error: $e');
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    contactController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    companyController.dispose();
    addressController.dispose();
    zipCodeController.dispose();
    paymentPhoneController.dispose();

    super.dispose();
  }
}
