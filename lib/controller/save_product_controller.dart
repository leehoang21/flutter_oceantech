import 'dart:typed_data';

import 'package:flutter_oceantech/common/service.dart';
import 'package:flutter_oceantech/models/product_model.dart';
import 'package:get/get.dart';
import '../common/controller_mixin.dart';
import '../repositories/product_repository.dart';

final class SaveProductController extends GetxController with ControllerMixin {
  final ProductRepository productRepository;
  SaveProductController(this.productRepository);

  Future<void> saveProduct({
    required String name,
    required String description,
    required String price,
    required Map<String, List<String>> attribute,
    required List<String> categories,
    required String quantity,
    required List<Uint8List> images,
    required String uid,
  }) async {
    try {
      final p = ProductModel(
        name: name,
        description: description,
        price: double.tryParse(price) ?? 0.0,
        attribute: attribute,
        categories: categories,
        quantity: int.tryParse(quantity) ?? 0,
        images: images,
        uid: uid,
        owner: Get.find<AppService>().currentUser,
      );
      await productRepository.save(p);
      Get.back();
    } catch (e) {
      showErrorAlert('Failed to save product: $e', () {});
    }
  }

  // navigatedToDetail(ProductModel product) {
  //   Get.toNamed('/product-detail', arguments: product);
  // }
}
