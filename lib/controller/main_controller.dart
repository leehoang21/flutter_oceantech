import 'package:get/get.dart';
import '../common/controller_mixin.dart';
import '../repositories/cart_repository.dart';

class MainController extends GetxController with ControllerMixin {
  int _index = 0;
  final CartRepository cartRepository;

  MainController(this.cartRepository);

  int get currentIndex => _index;

  void changePage(int index) {
    _index = index;
    update();
  }

  @override
  void onInit() {
    cartRepository.get();
    super.onInit();
  }
}
