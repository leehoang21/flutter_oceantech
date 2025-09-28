import 'package:get/get.dart';
import '../controller/main_controller.dart';
import '../controller/product_controller.dart';
import '../controller/profile_controller.dart';
import '../repositories/product_repository.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProductController(Get.find<ProductRepository>()));
    Get.lazyPut(() => MainController(Get.find()));
    Get.lazyPut(() => ProfileController());
  }
}
