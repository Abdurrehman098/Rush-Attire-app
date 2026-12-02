
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../model/user_model.dart';
import '../services/firebase_auth_service.dart';


class AuthRepository {
  final FirebaseAuthServices service;
  final FirebaseFirestore db = FirebaseFirestore.instance;

  AuthRepository(this.service);

  // Login
  Future<UserCredential> login(String email, String password) async {
    return await service.login(email, password);
  }

  // Signup + Save User Data
  Future<UserCredential> signUp(
      String name,
      String email,
      String password,
      ) async {
    final result = await service.signUp(email, password);

    final user = result.user;

    if (user != null) {
      UserModel userModel = UserModel(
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

  // Google Sign In
  Future<UserCredential> continueWithGoogle() async {
    return await service.continueWithGoogle();
  }

  // Forget Password
  Future<void> forgetPassword(String email) async {
    await service.forgetPassword(email);
  }

  // Logout
  Future<void> logout() async {
    await service.logout();
  }
}
