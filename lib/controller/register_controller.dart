import 'package:flutter_oceantech/models/address_model.dart';
import 'package:get/get.dart';

import '../../../common/controller_mixin.dart';
import '../../../models/user_model.dart';
import '../presentation/routes.dart';
import '../repositories/auth_repository.dart';
import '../repositories/user_repository.dart';

class RegisterController extends GetxController with ControllerMixin {
  final AuthRepository authRepository;
  final UserRepository userRepository;

  RegisterController(this.authRepository, this.userRepository);

  Future<void> register(String email, String password) async {
    final user =
        UserModel(email: email, uid: '', address: AddressModel.empty());
    final result = await authRepository.signUp(user, password);
    if (result != null) {
      showErrorAlert('Register error', () {});
    } else {
      userRepository.save(user);
      Get.offAndToNamed(RouteList.mainScreen);
    }
  }
}
