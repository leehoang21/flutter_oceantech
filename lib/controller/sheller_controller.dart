import 'dart:async';

import 'package:flutter_oceantech/common/service.dart';
import 'package:flutter_oceantech/common/utils.dart';
import 'package:flutter_oceantech/models/product_model.dart';
import 'package:get/get.dart';
import '../common/controller_mixin.dart';
import '../repositories/product_repository.dart';

final class ShellerController extends GetxController with ControllerMixin {
  final ProductRepository productRepository;

  List<ProductModel> _products = [];
  List<ProductModel> get products => _products;

  StreamSubscription? _subscription;
  ShellerController(this.productRepository);

  @override
  onInit() {
    super.onInit();
    get();
  }

  void get() {
    _subscription?.cancel();
    _subscription = productRepository
        .getToOwner(
      Get.find<AppService>().currentUser,
    )
        .listen((result) {
      if (!isNullEmpty(result.$2)) {
        showErrorAlert('get product error', () {});
      } else {
        _products = result.$1;
        update();
      }
    });
  }

  void save(ProductModel product) async {
    final result = await productRepository.save(product);
    if (!isNullEmpty(result?.$2)) {
      showErrorAlert('save product error', () {});
    } else {
      get();
    }
  }

  void delete(ProductModel product) async {
    final result = await productRepository.delete(product.uid);
    if (!isNullEmpty(result)) {
      showErrorAlert('delete product error', () {});
    } else {
      get();
    }
  }
}
