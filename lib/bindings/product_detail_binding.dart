import 'package:get/get.dart';
import '../controller/product_detail_controller.dart';
import '../repositories/product_repository.dart';

class ProductDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() =>
        ProductDetailController(Get.find<ProductRepository>(), Get.find()));
  }
}
