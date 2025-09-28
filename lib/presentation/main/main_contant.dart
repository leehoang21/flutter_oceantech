import 'package:flutter/material.dart';

import '../product/product_view.dart';
import '../profile/profile_view.dart';

class MainConstants {
  static const floatingActionButtonDimension = 56;
  static const floatingActionButtonIconSize = 52;

  static const screenAnimatingDuration = Duration(milliseconds: 300);

  static final List<Map<String, dynamic>> bottomIconsData = [
    {
      "iconPath": Icons.home,
      "label": 'Products',
    },
    {
      "iconPath": Icons.home,
      "label": 'My page',
    },
  ];

  static final screens = [
    const ProductScreen(),
    const ProfileScreen(),
  ];
}
