import 'package:flutter_oceantech/common/firebase_config.dart';
import 'package:get/get.dart';

import '../controller/login_controller.dart';
import '../controller/register_controller.dart';
import '../repositories/auth_repository.dart';
import '../repositories/cart_repository.dart';
import '../repositories/product_repository.dart';
import '../repositories/user_repository.dart';
import 'service.dart';

class GetDi {
  static Future<Map<String, Map<String, String>>> init() async {
    //config
    Get.put(FirebaseConfig());
    await Get.find<FirebaseConfig>().init();
    //service
    Get.put(AppService());
    Get.put(AuthRepository(Get.find<FirebaseConfig>()));
    Get.put(ProductRepository(Get.find<FirebaseConfig>()));
    Get.put(UserRepository(Get.find<FirebaseConfig>()));
    Get.put(CartRepository(Get.find<FirebaseConfig>()));
    //controller
    Get.put(LoginController(
        Get.find<AuthRepository>(), Get.find<UserRepository>()));
    Get.put(RegisterController(
        Get.find<AuthRepository>(), Get.find<UserRepository>()));

    return {};
  }
}
