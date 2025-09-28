import 'package:get/get.dart';
import '../common/controller_mixin.dart';
import '../common/service.dart';
import '../models/user_model.dart';
import '../presentation/routes.dart';

class ProfileController extends GetxController
    with ControllerMixin
    implements GetxService {
  UserModel? _currentUser;

  UserModel get currentUser => _currentUser ?? UserModel.empty();

  @override
  onInit() {
    _currentUser = Get.find<AppService>().currentUser;
    update();
    super.onInit();
  }

  logout() async {
    Get.offAllNamed(RouteList.loginScreen);
  }
}
