import 'package:flutter_oceantech/presentation/routes.dart';
import 'package:get/get.dart';
import '../../../common/controller_mixin.dart';
import '../../../models/product_model.dart';
import '../repositories/cart_repository.dart';
import '../repositories/product_repository.dart';

final class ProductDetailController extends GetxController
    with ControllerMixin {
  final ProductRepository productRepository;
  final CartRepository cartRepository;
  ProductModel data = ProductModel.empty();

  ProductDetailController(this.productRepository, this.cartRepository);

  @override
  onInit() {
    Get.arguments != null ? _init(Get.arguments as ProductModel) : null;
    super.onInit();
  }

  _init(ProductModel data) {
    this.data = data;
    update();
  }

  checkout(ProductModel product) {
    Get.toNamed(RouteList.checkout, arguments: [product]);
  }

  addCart() async {
    final result = await cartRepository.add(data);
    if (result != null) {
      showErrorAlert('add to cart error', () {});
    } else {
      Get.toNamed(RouteList.cart);
    }
  }
}
