
class UserProfileModel {
  final String name;
  final String email;
  final List<String> addresses;
  final String? photoBase64;

  UserProfileModel({
    required this.name,
    required this.email,
    required this.addresses,
    this.photoBase64,
  });

  factory UserProfileModel.fromMap(Map<String, dynamic> data) {
    return UserProfileModel(
      name: data['name']?.toString() ?? '',
      email: data['email']?.toString() ?? '',
      addresses: List<String>.from(data['addresses'] ?? []),
      photoBase64: data['photoBase64']?.toString(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'addresses': addresses,
      'photoBase64': photoBase64,
    };
  }
}
