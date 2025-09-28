import 'package:flutter_oceantech/bindings/cart_binding.dart';
import 'package:flutter_oceantech/bindings/product_detail_binding.dart';
import 'package:flutter_oceantech/bindings/save_product_binding.dart';
import 'package:flutter_oceantech/bindings/sheller_binding.dart';
import 'package:flutter_oceantech/presentation/cart/cart_view.dart';
import 'package:flutter_oceantech/presentation/main/main_view.dart';
import 'package:flutter_oceantech/presentation/payment/payment_view.dart';
import 'package:flutter_oceantech/presentation/save_product/save_product_view.dart';
import 'package:flutter_oceantech/presentation/sheller/sheller_view.dart';
import 'package:get/get.dart';

import '../bindings/checkout_binding.dart';
import '../bindings/main_binding.dart';
import 'checkout/checkout_view.dart';
import 'login/login_view.dart';

import 'product/product_view.dart';
import 'product_detail/product_detail_view.dart';
import 'profile/profile_view.dart';
import 'register/register_view.dart';

class RouteList {
  static const String registerScreen = '/register';
  static const String loginScreen = '/login';
  static const String mainScreen = '/main';
  static const String productScreen = '/product';
  static const String profileScreen = '/profile';
  static const String productDetailScreen = '/product-detail';
  static const String checkout = '/checkout';
  static const String payment = '/payment';
  static const String cart = '/cart';

  static const String sheller = '/sheller';
  static const String saveProduct = '/save-product';
}

class Routes {
  static List<GetPage> routes = [
    GetPage(name: RouteList.registerScreen, page: () => const RegisterScreen()),
    GetPage(name: RouteList.loginScreen, page: () => const LoginScreen()),
    GetPage(
      name: RouteList.mainScreen,
      page: () => const MainScreen(),
      binding: MainBinding(),
      children: [
        GetPage(
            name: RouteList.productScreen, page: () => const ProductScreen()),
        GetPage(
            name: RouteList.profileScreen, page: () => const ProfileScreen()),
      ],
    ),
    GetPage(
        name: RouteList.productDetailScreen,
        page: () => const ProductDetailScreen(),
        bindings: [ProductDetailBinding()]),
    GetPage(
      name: RouteList.checkout,
      page: () => const CheckoutScreen(),
      binding: CheckoutBinding(),
    ),
    GetPage(
      name: RouteList.payment,
      page: () => const PaymentScreen(),
    ),
    GetPage(
        name: RouteList.cart,
        page: () => const CartScreen(),
        bindings: [CartBinding()]),
    GetPage(
        name: RouteList.sheller,
        page: () => const ShellerScreen(),
        bindings: [ShellerBinding()]),
    GetPage(
      name: RouteList.saveProduct,
      page: () => const SaveProductScreen(),
      binding: SaveProductBinding(),
    ),
  ];
}
