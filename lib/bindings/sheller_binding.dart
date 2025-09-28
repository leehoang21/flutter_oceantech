import 'package:flutter_oceantech/controller/sheller_controller.dart';
import 'package:get/get.dart';

class ShellerBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ShellerController(Get.find()));
  }
}
