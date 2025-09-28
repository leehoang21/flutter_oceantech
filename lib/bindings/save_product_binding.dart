import 'package:flutter_oceantech/controller/save_product_controller.dart';
import 'package:get/get.dart';

class SaveProductBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SaveProductController(Get.find()));
  }
}
