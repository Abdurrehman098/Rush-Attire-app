
import 'package:flutter/material.dart';
import 'package:countrify/countrify.dart';

import '../data/model/order_model.dart';
import '../data/repositories/checkout_repository.dart';
import '../data/services/order_service.dart';
import 'cart_provider.dart';

class CheckoutProvider extends ChangeNotifier {
  final CheckoutRepository repository;
  final OrderService orderService;

  CheckoutProvider(this.repository, this.orderService);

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
  bool isSavingAddress = false;
  bool isLoadingAddress = false;

  // Check delivery information
  bool get hasDeliveryInfo {
    return contactController.text.trim().isNotEmpty &&
        firstNameController.text.trim().isNotEmpty &&
        lastNameController.text.trim().isNotEmpty &&
        addressController.text.trim().isNotEmpty &&
        zipCodeController.text.trim().isNotEmpty &&
        selectedCountry.isNotEmpty &&
        selectedCountryCode.isNotEmpty &&
        selectedState.isNotEmpty &&
        selectedStateId != null &&
        selectedCity.isNotEmpty;
  }

  // Select country
  void selectCountry(Country country) {
    selectedCountry = country.name;
    selectedCountryCode = country.alpha2Code;

    selectedState = '';
    selectedStateId = null;
    selectedCity = '';

    notifyListeners();
  }

  // Select state
  void selectState(CountryState state) {
    selectedState = state.name;
    selectedStateId = state.id;
    selectedCity = '';

    notifyListeners();
  }

  // Select city
  void selectCity(City city) {
    selectedCity = city.name;
    notifyListeners();
  }

  // Select payment method
  void selectPayment(String method) {
    selectedPaymentMethod = method;
    notifyListeners();
  }

  // Change billing address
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
      final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

      if (!emailRegex.hasMatch(input)) {
        return 'Enter a valid email';
      }
    } else {
      final phone = input.replaceAll(RegExp(r'[\s\-+]'), '');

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

  // Zip code validation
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

    final phone = value.replaceAll(RegExp(r'[\s\-+]'), '');

    if (!RegExp(r'^\d{10,15}$').hasMatch(phone)) {
      return 'Enter a valid phone number';
    }

    return null;
  }

  // Validate country, state and city
  bool validateDeliveryFields() {
    return selectedCountry.isNotEmpty &&
        selectedCountryCode.isNotEmpty &&
        selectedState.isNotEmpty &&
        selectedStateId != null &&
        selectedCity.isNotEmpty;
  }

  // Save delivery information
  Future<bool> saveDeliveryInfo() async {
    if (isSavingAddress) return false;

    try {
      isSavingAddress = true;
      notifyListeners();

      await repository.saveDeliveryInfo({
        'contact': contactController.text.trim(),
        'firstName': firstNameController.text.trim(),
        'lastName': lastNameController.text.trim(),
        'company': companyController.text.trim(),
        'address': addressController.text.trim(),
        'zipCode': zipCodeController.text.trim(),
        'country': selectedCountry,
        'countryCode': selectedCountryCode,
        'state': selectedState,
        'stateId': selectedStateId,
        'city': selectedCity,
      });

      return true;
    } catch (e) {
      debugPrint('Save Delivery Error: $e');
      return false;
    } finally {
      isSavingAddress = false;
      notifyListeners();
    }
  }

  // Load saved delivery information
  Future<bool> loadSavedDeliveryInfo() async {
    if (isLoadingAddress) return false;

    try {
      isLoadingAddress = true;
      notifyListeners();

      final data = await repository.getDeliveryInfo();

      if (data == null) return false;

      contactController.text = data['contact'] ?? '';
      firstNameController.text = data['firstName'] ?? '';
      lastNameController.text = data['lastName'] ?? '';
      companyController.text = data['company'] ?? '';
      addressController.text = data['address'] ?? '';
      zipCodeController.text = data['zipCode'] ?? '';

      selectedCountry = data['country'] ?? '';
      selectedCountryCode = data['countryCode'] ?? '';
      selectedState = data['state'] ?? '';
      selectedCity = data['city'] ?? '';

      final stateId = data['stateId'];
      selectedStateId = stateId is num ? stateId.toInt() : null;

      return hasDeliveryInfo;
    } catch (e) {
      debugPrint('Load Delivery Error: $e');
      return false;
    } finally {
      isLoadingAddress = false;
      notifyListeners();
    }
  }

  // Place order with cart products
  Future<bool> placeOrder({
    required CartProvider cartProvider,
  }) async {
    if (isLoading) return false;

    if (cartProvider.items.isEmpty) {
      return false;
    }

    if (!hasDeliveryInfo || !validateDeliveryFields()) {
      return false;
    }

    if (validatePaymentPhone(paymentPhoneController.text) != null) {
      return false;
    }

    try {
      isLoading = true;
      notifyListeners();

      // Convert cart items into order products
      final orderProducts = cartProvider.items.map((item) {
        return OrderProduct(
          name: item.product.name,
          imageUrl: item.product.imageUrl,
          color: item.selectedColor,
          size: item.selectedSize,
          price: item.product.price,
          quantity: item.quantity,
        );
      }).toList();

      // Delivery and payment details
      final deliveryDetails = {
        'contact': contactController.text.trim(),
        'firstName': firstNameController.text.trim(),
        'lastName': lastNameController.text.trim(),
        'company': companyController.text.trim(),
        'address': addressController.text.trim(),
        'zipCode': zipCodeController.text.trim(),
        'country': selectedCountry,
        'countryCode': selectedCountryCode,
        'state': selectedState,
        'city': selectedCity,
        'shippingMethod': shippingMethod,
        'paymentMethod': selectedPaymentMethod,
        'paymentPhone': paymentPhoneController.text.trim(),
        'sameBillingAddress': sameBillingAddress,
      };

      // Save order in Firestore
      await orderService.createOrder(
        products: orderProducts,
        totalAmount: cartProvider.grandTotal,
        deliveryDetails: deliveryDetails,
      );

      // Clear cart after successful order creation.
      // If clearing fails, the order is still successfully placed.
      try {
        await cartProvider.clearCart();
      } catch (cartError) {
        debugPrint('Cart Clear Error: $cartError');
      }

      return true;
    } catch (e) {
      debugPrint('Place Order Error: $e');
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
