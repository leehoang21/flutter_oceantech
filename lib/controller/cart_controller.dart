import 'package:flutter_oceantech/common/service.dart';
import 'package:flutter_oceantech/models/product_model.dart';
import 'package:get/get.dart';
import '../common/controller_mixin.dart';
import '../presentation/routes.dart';
import '../repositories/cart_repository.dart';

final class CartController extends GetxController with ControllerMixin {
  final CartRepository cartRepository;

  List<(bool, ProductModel)> _products = [];
  List<(bool, ProductModel)> get products => _products;

  CartController(this.cartRepository);

  @override
  onInit() {
    super.onInit();
    _products =
        Get.find<AppService>().cart.products.map((e) => (false, e)).toList();
  }

  void delete(ProductModel product) async {
    final result = await cartRepository.delete(product);
    if (result != null) {
      showErrorAlert('delete cart error', () {});
    } else {
      _products =
          Get.find<AppService>().cart.products.map((e) => (false, e)).toList();
      update();
    }
  }

  void toggleSelect(int index) {
    final item = _products[index];
    _products[index] = (!item.$1, item.$2);
    update();
  }

  checkout() {
    final products =
        _products.where((element) => element.$1).map((e) => e.$2).toList();
    if (products.isEmpty) {
      showErrorAlert('no product selected', () {});
      return;
    }
    Get.toNamed(RouteList.checkout, arguments: products);
  }
}
