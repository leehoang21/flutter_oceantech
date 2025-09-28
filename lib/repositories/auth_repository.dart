import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_oceantech/common/firebase_config.dart';
import 'package:get/get.dart';
import '../models/user_model.dart';

class AuthRepository extends GetxService {
  final FirebaseConfig config;

  AuthRepository(this.config);

  Future<String?> signUp(UserModel user, String password) async {
    try {
      await config.auth.createUserWithEmailAndPassword(
        email: user.email,
        password: password,
      );
    } on Exception catch (e) {
      return e.toString();
    }
    return null;
  }

  Future<String?> signIn(String email, String password) async {
    try {
      final credential = EmailAuthProvider.credential(
        email: email,
        password: password,
      );
      await config.auth.signInWithCredential(credential);
    } on Exception catch (e) {
      return e.toString();
    }
    return null;
  }
}
