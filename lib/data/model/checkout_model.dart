import 'package:cloud_firestore/cloud_firestore.dart';

class CheckoutModel {
  final String contact;
  final String country;
  final String countryCode;
  final String state;
  final String city;
  final String firstName;
  final String lastName;
  final String company;
  final String address;
  final String zipCode;
  final String shippingMethod;
  final String paymentMethod;
  final String paymentPhone;
  final bool sameBillingAddress;
  final String paymentStatus;
  final DateTime createdAt;

  CheckoutModel({
    required this.contact,
    required this.country,
    required this.countryCode,
    required this.state,
    required this.city,
    required this.firstName,
    required this.lastName,
    required this.company,
    required this.address,
    required this.zipCode,
    required this.shippingMethod,
    required this.paymentMethod,
    required this.paymentPhone,
    required this.sameBillingAddress,
    this.paymentStatus = 'Pending',
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'contact': contact,
      'country': country,
      'countryCode': countryCode,
      'state': state,
      'city': city,
      'firstName': firstName,
      'lastName': lastName,
      'company': company,
      'address': address,
      'zipCode': zipCode,
      'shippingMethod': shippingMethod,
      'paymentMethod': paymentMethod,
      'paymentPhone': paymentPhone,
      'sameBillingAddress': sameBillingAddress,
      'paymentStatus': paymentStatus,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}