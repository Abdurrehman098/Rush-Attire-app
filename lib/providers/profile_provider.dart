
import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../data/model/user_profile_model.dart';
import '../data/repositories/user_profile_repository.dart';

class ProfileProvider extends ChangeNotifier {
  final ProfileRepository repository;

  ProfileProvider(this.repository) {
    getProfile();
  }

  UserProfileModel? profile;
  StreamSubscription<UserProfileModel>? _subscription;

  bool isLoading = true;
  bool isSaving = false;
  String? error;

  void getProfile() {
    isLoading = true;
    error = null;
    notifyListeners();

    _subscription?.cancel();

    _subscription = repository.getProfile().listen(
          (data) {
        profile = data;
        isLoading = false;
        error = null;
        notifyListeners();
      },
      onError: (e) {
        error = e.toString();
        isLoading = false;
        notifyListeners();
      },
    );
  }

  Future<String?> pickImage() async {
    try {
      final picker = ImagePicker();

      final image = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 30,
        maxWidth: 400,
        maxHeight: 400,
      );

      if (image == null) return null;

      final bytes = await image.readAsBytes();
      final encodedImage = base64Encode(bytes);

      if (encodedImage.length > 700 * 1024) {
        throw Exception('Please select a smaller image.');
      }

      return encodedImage;
    } catch (e) {
      error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  Future<bool> updateProfile({
    required String name,
    required List<String> addresses,
    String? photoBase64,
  }) async {
    try {
      isSaving = true;
      error = null;
      notifyListeners();

      final currentProfile = profile;

      final updatedProfile = UserProfileModel(
        name: name.trim(),
        email: currentProfile?.email ?? '',
        addresses: addresses,
        photoBase64: photoBase64 ?? currentProfile?.photoBase64,
      );

      await repository.updateProfile(updatedProfile);

      isSaving = false;
      notifyListeners();

      return true;
    } catch (e) {
      error = e.toString();
      isSaving = false;
      notifyListeners();

      return false;
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
