
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../model/user_model.dart';
import '../services/firebase_auth_service.dart';

class AuthRepository {
  final FirebaseAuthServices service;
  final FirebaseFirestore db;

  AuthRepository(
      this.service, {
        FirebaseFirestore? firestore,
      }) : db = firestore ?? FirebaseFirestore.instance;

  Future<UserCredential> login(
      String email,
      String password,
      ) async {
    return await service.login(email, password);
  }

  Future<UserCredential> signUp(
      String name,
      String email,
      String password,
      ) async {
    final result = await service.signUp(email, password);

    final user = result.user;

    if (user != null) {
      final userModel = UserModel(
        uid: user.uid,
        name: name,
        email: email,
        createdAt: DateTime.now(),
      );

      await db.collection('users').doc(user.uid).set(
        userModel.toMap(),
      );
    }

    return result;
  }

  Future<UserCredential> continueWithGoogle() async {
    final result = await service.continueWithGoogle();

    final user = result.user;

    if (user != null) {
      final userRef = db.collection('users').doc(user.uid);
      final userSnapshot = await userRef.get();

      if (!userSnapshot.exists) {
        final userModel = UserModel(
          uid: user.uid,
          name: user.displayName ?? '',
          email: user.email ?? '',
          imageUrl: user.photoURL,
          createdAt: DateTime.now(),
        );

        await userRef.set(userModel.toMap());
      }
    }

    return result;
  }

  Future<void> forgetPassword(String email) async {
    await service.forgetPassword(email);
  }

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    await service.changePassword(
      currentPassword: currentPassword,
      newPassword: newPassword,
    );
  }

  Future<void> logout() async {
    await service.logout();
  }
}
