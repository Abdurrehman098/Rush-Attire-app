
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthServices {
  final FirebaseAuth auth = FirebaseAuth.instance;

  // Login
  Future<UserCredential> login(String email, String password) async {
    return await auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // Signup
  Future<UserCredential> signUp(String email, String password) async {
    return await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // Google Sign In
  Future<UserCredential> continueWithGoogle() async {
    String webClientId =
        "738569619258-h9asbmg6139bs6bas3bvalauoabn7vi8.apps.googleusercontent.com";

    GoogleSignIn signIn = GoogleSignIn.instance;

    await signIn.initialize(serverClientId: webClientId);

    GoogleSignInAccount account = await signIn.authenticate();

    GoogleSignInAuthentication googleAuth = account.authentication;

    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    return await auth.signInWithCredential(credential);
  }

  // Forget Password
  Future<void> forgetPassword(String email) async {
    await auth.sendPasswordResetEmail(email: email.trim());
  }

  // Logout
  Future<void> logout() async {
    await auth.signOut();
  }
}
