import 'package:flutter/material.dart';
import 'package:flutter_oceantech/presentation/widgets/image_app.dart';
import 'package:get/get.dart';

import '../../../controller/product_detail_controller.dart';

class ProductImageWidget extends StatefulWidget {
  const ProductImageWidget({super.key});

  @override
  State<ProductImageWidget> createState() => _ProductImageWidgetState();
}

class _ProductImageWidgetState extends State<ProductImageWidget> {
  int _index = 0;
  final PageController _pageController = PageController(initialPage: 0);
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProductDetailController>(
      builder: (controller) {
        return Column(
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 200,
                  width: MediaQuery.of(context).size.width - 80,
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: controller.data.images.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return AppImageWidget(
                        path: '',
                        bytes: controller.data.images[index],
                        fit: BoxFit.fitWidth,
                        width: MediaQuery.of(context).size.width - 80,
                        borderRadius: BorderRadius.circular(20),
                      );
                    },
                  ),
                ),
                Positioned(
                  right: 10,
                  bottom: 86,
                  child: IconButton(
                    onPressed: () {
                      if (_index < controller.data.images.length - 1) {
                        _index++;
                        setState(() {});
                        _pageController.animateToPage(
                          _index,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                    icon: const Icon(Icons.arrow_forward_ios, size: 14),
                    style: IconButton.styleFrom(
                      padding: EdgeInsets.zero,
                      backgroundColor: const Color(0xffbbbbbb),
                      elevation: 1,
                      shadowColor: const Color(0xFF232327),
                    ),
                  ),
                ),
                Positioned(
                  left: 10,
                  bottom: 86,
                  child: IconButton(
                    onPressed: () {
                      if (_index > 0) {
                        _index--;
                        setState(() {});
                        _pageController.animateToPage(
                          _index,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      }
                    },
                    icon: const Icon(Icons.arrow_back_ios, size: 14),
                    style: IconButton.styleFrom(
                      padding: EdgeInsets.zero,
                      backgroundColor: const Color(0xffbbbbbb),
                      elevation: 1,
                      shadowColor: const Color(0xFF232327),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int i = 0; i < controller.data.images.length; i++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.only(right: 5),
                    width: _index == i ? 20 : 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: _index == i
                          ? const Color(0xff232327)
                          : const Color(0xffbbbbbb),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}
