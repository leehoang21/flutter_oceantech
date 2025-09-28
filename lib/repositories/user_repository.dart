import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_oceantech/common/default_environment.dart';
import 'package:flutter_oceantech/common/firebase_config.dart';
import 'package:get/get.dart';
import '../models/address_model.dart';
import '../models/user_model.dart';

class UserRepository extends GetxService {
  final FirebaseConfig config;

  UserRepository(this.config);

  DocumentReference<Object?> get _doc => config.userDoc
      .collection(config.auth.currentUser?.uid ?? 'default_user')
      .doc(DefaultEnvironment.profile);

  Future<(UserModel, String)> get() async {
    try {
      final user = await _doc.get();
      if (user.exists) {
        return (UserModel.fromReference(user), '');
      }
      return (
        UserModel(
          uid: config.auth.currentUser?.uid ?? '',
          email: config.auth.currentUser?.email ?? '',
          address: AddressModel.empty(),
        ),
        ''
      );
    } on Exception catch (e) {
      return (UserModel.empty(), e.toString());
    }
  }

  Future<String?> save(UserModel model) async {
    try {
      await _doc.set(model.toJson());
    } on Exception catch (e) {
      return e.toString();
    }
    return null;
  }
}
