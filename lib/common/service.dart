import 'package:flutter_oceantech/models/cart_model.dart';

import '../models/user_model.dart';

class AppService {
  UserModel _currentUser = UserModel.empty();
  CartModel _cart = CartModel.empty();
  UserModel get currentUser => _currentUser;
  CartModel get cart => _cart;

  void setCurrentUser(UserModel user) {
    _currentUser = user;
  }

  void setCart(CartModel cart) {
    _cart = cart;
  }
}
