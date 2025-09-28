import 'dart:async';
import 'package:flutter_oceantech/common/utils.dart';
import 'package:flutter_oceantech/models/product_model.dart';
import 'package:get/get.dart';
import '../common/controller_mixin.dart';
import '../repositories/product_repository.dart';

final class ProductController extends GetxController
    with ControllerMixin
    implements GetxService {
  final ProductRepository productRepository;

  StreamSubscription? _subscription;
  List<ProductModel> _products = [];
  List<ProductModel> get products => _products;

  ProductController(this.productRepository);

  @override
  onInit() {
    super.onInit();
    getAll();
  }

  void getAll() async {
    _subscription?.cancel();
    _subscription = productRepository.getAll().listen(
      (event) {
        if (!isNullEmpty(event.$2)) {
          showErrorAlert('get Product error', () {});
        } else {
          _products = event.$1;
          update();
        }
      },
    );
  }

  navigatedToDetail(ProductModel product) {
    Get.toNamed('/product-detail', arguments: product);
  }
}
