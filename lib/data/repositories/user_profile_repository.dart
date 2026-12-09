
import '../model/user_profile_model.dart';
import '../services/user_profile_service.dart';

class ProfileRepository {
  final ProfileService _service;

  ProfileRepository({ProfileService? service})
      : _service = service ?? ProfileService();

  Stream<UserProfileModel> getProfile() {
    return _service.getProfile();
  }

  Future<void> updateProfile(UserProfileModel profile) {
    return _service.updateProfile(profile);
  }
}
