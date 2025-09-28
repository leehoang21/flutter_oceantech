import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_oceantech/common/default_environment.dart';
import 'package:flutter_oceantech/common/firebase_config.dart';
import 'package:flutter_oceantech/common/utils.dart';
import 'package:flutter_oceantech/models/user_model.dart';
import 'package:get/get.dart';

import '../models/product_model.dart';

class ProductRepository extends GetxService {
  final FirebaseConfig config;

  ProductRepository(this.config);

  CollectionReference<Map<String, dynamic>> get _collection =>
      config.userDoc.collection(DefaultEnvironment.products);

  Future<(ProductModel?, String)?> save(ProductModel model) async {
    try {
      if (isNullEmpty(model.uid)) {
        final doc = _collection.add(model.toJson());
        return (model.copyWith(uid: (await doc).id), '');
      } else {
        await _collection.doc(model.uid).update(model.toJson());
        return (model, '');
      }
    } on Exception catch (e) {
      return (null, e.toString());
    }
  }

  Future<String?> delete(String uid) async {
    try {
      await _collection.doc(uid).delete();
    } on Exception catch (e) {
      return e.toString();
    }
    return null;
  }

  Stream<(List<ProductModel>, String)> getAll() {
    final result =
        _collection.snapshots().map<(List<ProductModel>, String)>((event) {
      try {
        final list =
            event.docs.map((e) => ProductModel.fromReference(e)).toList();
        return (list, '');
      } catch (e) {
        return ([], e.toString());
      }
    });
    return result;
  }

  Stream<(List<ProductModel>, String)> getToOwner(UserModel user) {
    final result = _collection
        .where('owner.email', isEqualTo: user.email)
        .snapshots()
        .map<(List<ProductModel>, String)>((event) {
      try {
        final list =
            event.docs.map((e) => ProductModel.fromReference(e)).toList();
        return (list, '');
      } catch (e) {
        return ([], e.toString());
      }
    });
    return result;
  }
}
