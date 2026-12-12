import 'package:firebase_auth/firebase_auth.dart';

class firebase_Auth {
  final FirebaseAuth firebase_auth = FirebaseAuth.instance;

  Future <bool> loginAccount(String email, String password) async {
    UserCredential loginUser = await firebase_auth
        .createUserWithEmailAndPassword(
        email: email,
        password: password);
    if (loginUser.user != null) {
      return true;
    }
    else {
      return true;
    }
  }


  Future<bool> SigninAccount(String email, String password) async {
    UserCredential SiginUser = await firebase_auth
        .createUserWithEmailAndPassword(
        email: email,
        password: password);
    if (SiginUser.user != null) {
      return true;
    }
    else {
      return true;
    }
  }


  Future<bool> logoutAccount() async {
    await firebase_auth.signOut();
    return true;
  }

  Future<bool> resetPassword(String email) async {
    await firebase_auth.sendPasswordResetEmail(email: email);
    return true;
  }

  Future<bool> deleteAccount() async {
    await firebase_auth.currentUser!.delete();
    return true;
  }
}