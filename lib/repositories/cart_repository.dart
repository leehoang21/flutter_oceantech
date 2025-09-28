import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_oceantech/common/default_environment.dart';
import 'package:flutter_oceantech/common/firebase_config.dart';
import 'package:flutter_oceantech/common/service.dart';
import 'package:flutter_oceantech/models/cart_model.dart';
import 'package:flutter_oceantech/models/product_model.dart';
import 'package:get/get.dart';

class CartRepository extends GetxService {
  final FirebaseConfig config;

  CartRepository(this.config);

  DocumentReference<Object?> get _doc => config.userDoc
      .collection(config.auth.currentUser?.uid ?? 'default_user')
      .doc(DefaultEnvironment.cart);

  Future<(CartModel, String)> get() async {
    try {
      final model = await _doc.get();
      if (model.exists) {
        final result =
            (CartModel.fromJson(model.data() as Map<String, dynamic>), '');
        Get.find<AppService>().setCart(result.$1);
        return result;
      }
      return (CartModel.empty(), '');
    } on Exception catch (e) {
      return (CartModel.empty(), e.toString());
    }
  }

  Future<String?> add(ProductModel model) async {
    try {
      final cart = Get.find<AppService>().cart;
      if (cart.products.map((e) => e.name).contains(model.name)) {
        return 'Product already in cart';
      }
      await _doc
          .set(cart.copyWith(products: [...cart.products, model]).toJson());
      Get.find<AppService>()
          .setCart(cart.copyWith(products: [...cart.products, model]));
    } on Exception catch (e) {
      return e.toString();
    }
    return null;
  }

  Future<String?> delete(ProductModel model) async {
    try {
      final cart = Get.find<AppService>().cart;
      final products =
          cart.products.where((element) => element.name != model.name).toList();
      await _doc.set(cart.copyWith(products: products).toJson());
      Get.find<AppService>().setCart(cart.copyWith(products: products));
    } on Exception catch (e) {
      return e.toString();
    }
    return null;
  }
}
