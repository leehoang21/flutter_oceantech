import 'package:flutter/material.dart';
import 'package:flutter_oceantech/presentation/product_detail/widgets/product_image_widget.dart';
import 'package:flutter_oceantech/presentation/routes.dart';
import 'package:get/get.dart';

import '../../controller/product_detail_controller.dart';
import 'widgets/product_detail_button_widget.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product detail"),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: const Icon(Icons.arrow_back),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Get.toNamed(RouteList.cart);
            },
            icon: const Icon(Icons.shopping_cart_outlined),
            style: IconButton.styleFrom(
              padding: EdgeInsets.zero,
              backgroundColor: Colors.grey.withOpacity(0.1),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: GetBuilder<ProductDetailController>(
          builder: (controller) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ProductImageWidget(),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  controller.data.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  controller.data.description,
                  style: const TextStyle(
                    fontSize: 14,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  "Categories: ${controller.data.categories.join(', ')}",
                  style: const TextStyle(
                    fontSize: 14,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Expanded(
                      child: ProductDetailButtonWidget(
                        color: Colors.orange,
                        title: "Add to cart",
                        icon: const Icon(
                          Icons.shopping_cart_outlined,
                          color: Colors.white,
                        ),
                        height: 45,
                        onPressed: () {
                          controller.addCart();
                        },
                      ),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: ProductDetailButtonWidget(
                        color: Colors.red,
                        title: "Buy now",
                        icon: const Icon(
                          Icons.payment,
                          color: Colors.white,
                        ),
                        height: 45,
                        onPressed: () {
                          Get.defaultDialog(
                            barrierDismissible: false,
                            title: '',
                            radius: 15,
                            content: SizedBox(
                              width: Get.width - 200,
                              child: _CheckoutDialog(
                                controller,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                )
              ],
            );
          },
        ),
      ),
    );
  }
}

class _CheckoutDialog extends StatefulWidget {
  const _CheckoutDialog(this.controller);
  final ProductDetailController controller;

  @override
  State<_CheckoutDialog> createState() => __CheckoutDialogState();
}

class __CheckoutDialogState extends State<_CheckoutDialog> {
  Map<String, String> _categories = {};
  int _quantity = 1;

  @override
  void initState() {
    _categories = widget.controller.data.attribute.keys
        .toList()
        .asMap()
        .map((key, value) => MapEntry(value, ''));

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text(
          'Select attributes',
          textAlign: TextAlign.center,
        ),
        const SizedBox(
          height: 20,
        ),
        for (var entry in widget.controller.data.attribute.entries)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("${entry.key}:",
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                  )),
              const SizedBox(
                width: 10,
              ),
              for (int i = 0; i < entry.value.length; i++)
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _categories[entry.key] = entry.value[i];
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 5, bottom: 10),
                    width: (Get.width - 200) / entry.value.length - 30,
                    padding:
                        const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                    decoration: BoxDecoration(
                      color: Colors.primaries[i % Colors.primaries.length]
                          .withOpacity(0.7),
                      borderRadius: BorderRadius.circular(20),
                      border: _categories[entry.key] == entry.value[i]
                          ? Border.all(color: Colors.orange, width: 2)
                          : null,
                    ),
                    child: Text(
                      entry.value[i],
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                )
            ],
          ),
        const SizedBox(
          height: 20,
        ),
        const Text(
          'Select quantity',
          textAlign: TextAlign.center,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: () {
                setState(() {
                  if (_quantity > 0) _quantity--;
                });
              },
              icon: const Icon(Icons.remove),
            ),
            Text(
              _quantity.toString(),
              style: const TextStyle(fontSize: 20),
            ),
            IconButton(
              onPressed: () {
                setState(() {
                  if (widget.controller.data.quantity > _quantity) _quantity++;
                });
              },
              icon: const Icon(Icons.add),
            ),
          ],
        ),
        const SizedBox(
          height: 30,
        ),
        TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.blue,
              minimumSize: const Size(100, 40),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            onPressed: () {
              Get.back();
              widget.controller.checkout(
                widget.controller.data.copyWith(
                  attribute:
                      _categories.map((key, value) => MapEntry(key, [value])),
                  quantity: _quantity,
                ),
              );
            },
            child: const Text(
              'Ok',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ))
      ],
    );
  }
}
