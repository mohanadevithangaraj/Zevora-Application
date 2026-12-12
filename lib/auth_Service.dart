// ignore_for_file: depend_on_referenced_packages

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart' show BuildContext, MaterialPageRoute, Navigator;
import 'package:fresh_track/screens/shopping_home.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final GoogleSignIn googleSignIn = GoogleSignIn();

  Future<UserCredential?> signInWithGoogle(BuildContext context) async {
    try {
      // Trigger Google Sign-In
      final GoogleSignInAccount? googleSignInAccount = await googleSignIn.signIn();

      // If the user cancels the sign-in process
      if (googleSignInAccount == null) return null;

      // Obtain GoogleSignInAuthentication
      final GoogleSignInAuthentication googleSignInAuthentication =
      await googleSignInAccount.authentication;

      // Create a new credential using the GoogleSignInAuthentication
      final OAuthCredential googleAuthCredential = GoogleAuthProvider.credential(
        accessToken: googleSignInAuthentication.accessToken,
        idToken: googleSignInAuthentication.idToken,
      );
      final auth = await FirebaseAuth.instance.signInWithCredential(googleAuthCredential);
      print(auth);
      if (auth.user != null) {
        Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (context)=> HomeScreen())); // Replace '/homepage' with your actual homepage route
      }
      return auth;
    } catch (error) {
      print('Error signing in with Google: $error');
      return null;
    }
  }

  Future<void> signOut() async {
    await googleSignIn.signOut();
    await _auth.signOut();
  }
}
