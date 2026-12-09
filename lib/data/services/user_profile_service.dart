
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../model/user_profile_model.dart';

class ProfileService {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  ProfileService({
    FirebaseFirestore? firestore,
    FirebaseAuth? auth,
  })  : _firestore = firestore ?? FirebaseFirestore.instance,
        _auth = auth ?? FirebaseAuth.instance;

  String get _userId {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('Please login first.');
    }

    return user.uid;
  }

  Stream<UserProfileModel> getProfile() {
    final user = _auth.currentUser;

    if (user == null) {
      return Stream.error(Exception('Please login first.'));
    }

    return _firestore
        .collection('users')
        .doc(user.uid)
        .snapshots()
        .map((snapshot) {
      final data = snapshot.data() ?? {};

      return UserProfileModel(
        name: data['name']?.toString() ?? user.displayName ?? '',
        email: user.email ?? '',
        addresses: List<String>.from(data['addresses'] ?? []),
        photoBase64: data['photoBase64']?.toString(),
      );
    });
  }

  Future<void> updateProfile(UserProfileModel profile) async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('Please login first.');
    }

    await user.updateDisplayName(profile.name);

    await _firestore.collection('users').doc(_userId).set({
      ...profile.toMap(),
      'email': user.email ?? '',
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }
}
