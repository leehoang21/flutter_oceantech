// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_oceantech/controller/main_controller.dart';
import 'package:get/get.dart';
import '../routes.dart';
import 'main_contant.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const _BuildBody(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          Get.toNamed(RouteList.cart);
        },
        child: const Icon(
          Icons.shopping_cart_outlined,
          size: 30,
        ),
      ),
      bottomNavigationBar: const _BuildBottomNavigationBar(),
    );
  }
}

class _BuildBottomNavigationBar extends StatelessWidget {
  const _BuildBottomNavigationBar();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MainController>(
      builder: (controller) {
        return BottomNavigationBarWidget(
          currentIndex: controller.currentIndex,
          onTap: (int value) {
            controller.changePage(value);
          },
          iconsData: MainConstants.bottomIconsData,
        );
      },
    );
  }
}

class _BuildBody extends StatelessWidget {
  const _BuildBody();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MainController>(
      builder: (controller) {
        return AnimatedSwitcher(
          duration: MainConstants.screenAnimatingDuration,
          child: MainConstants.screens[controller.currentIndex],
        );
      },
    );
  }
}

class BottomNavigationBarWidget extends StatelessWidget {
  const BottomNavigationBarWidget({
    super.key,
    required this.iconsData,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final void Function(int) onTap;
  final List<Map<String, dynamic>> iconsData;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      items: iconsData.asMap().entries.map((entry) {
        return BottomNavigationBarItem(
          icon: Padding(
            padding: const EdgeInsets.only(bottom: 8.0, top: 16.0),
            child: Icon(
              entry.value['iconPath'] as IconData,
              size: 24,
              color: entry.key == currentIndex ? Colors.black : Colors.grey,
            ),
          ),
          label: (entry.value["label"] as String),
        );
      }).toList(),
      selectedFontSize: 12,
      unselectedFontSize: 12,
    );
  }
}
