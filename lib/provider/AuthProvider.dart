import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  User? user;
  bool isLoading = false;

  Future<User?> signInWithGoogle() async {
    try {
      isLoading = true;
      notifyListeners();
      print("🔁 Google Sign-In Started...");

      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        print("⚠ Login cancelled by user");
        isLoading = false;
        notifyListeners();
        return null;
      }

      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential result = await _auth.signInWithCredential(credential);
      user = result.user;

      print("🎉 LOGIN SUCCESSFULLY ");
    } catch (e) {
      print("🚫 ERROR DURING LOGIN → $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }

    return user;
  }

  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      await _auth.signOut();
      user = null;
      print("🚪 User Logged Out");
      notifyListeners();
    } catch (e) {
      print("❌ Logout Error: $e");
    }
  }
}
