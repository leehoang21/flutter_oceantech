import 'package:flutter_oceantech/common/utils.dart';
import 'package:get/get.dart';

import '../../../common/controller_mixin.dart';
import '../common/service.dart';
import '../presentation/routes.dart';
import '../repositories/auth_repository.dart';
import '../repositories/user_repository.dart';

class LoginController extends GetxController with ControllerMixin {
  final AuthRepository authRepository;
  final UserRepository userRepository;

  LoginController(this.authRepository, this.userRepository);

  Future<void> login(String email, String password) async {
    final appService = Get.find<AppService>();
    final result = await authRepository.signIn(email, password);
    if (result != null) {
      showErrorAlert('login error', () {});
    } else {
      final result = await userRepository.get();
      if (isNullEmpty(result.$2)) {
        appService.setCurrentUser(result.$1);
      }
      Get.offAndToNamed(RouteList.mainScreen);
    }
  }
}
