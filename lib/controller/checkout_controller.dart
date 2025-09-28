import 'package:flutter_oceantech/common/service.dart';
import 'package:flutter_oceantech/models/address_model.dart';
import 'package:flutter_oceantech/models/product_model.dart';
import 'package:flutter_oceantech/presentation/routes.dart';
import 'package:get/get.dart';
import '../common/controller_mixin.dart';
import '../repositories/user_repository.dart';

final class CheckoutController extends GetxController with ControllerMixin {
  final UserRepository userRepository;
  List<ProductModel> _products = [];
  AddressModel? _address;

  CheckoutController(this.userRepository);
  double get totalPrice =>
      _products.fold(0, (sum, item) => sum + (item.price * item.quantity));

  List<ProductModel> get products => _products;
  AddressModel get address => _address ?? AddressModel.empty();

  updateAddress({
    String? address,
    String? province,
    String? commune,
    String? contact,
  }) {
    _address = _address?.copyWith(
      address: address,
      province: province,
      commune: commune,
      contact: contact,
    );
    final appService = Get.find<AppService>();
    appService
        .setCurrentUser(appService.currentUser.copyWith(address: _address));
    userRepository.save(appService.currentUser);
    update();
  }

  @override
  onInit() {
    _address = Get.find<AppService>().currentUser.address;
    _products = Get.arguments as List<ProductModel>;
    super.onInit();
  }

  checkout() async {
    Get.toNamed(RouteList.payment, arguments: {'totalPrice': totalPrice});
  }
}
