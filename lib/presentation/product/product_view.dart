import 'package:flutter/material.dart';
import 'package:flutter_oceantech/controller/product_controller.dart';
import 'package:flutter_oceantech/presentation/product/product_card_item.dart';
import 'package:get/get.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product"),
        centerTitle: true,
      ),
      body: GetBuilder<ProductController>(
        builder: (controller) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 5,
                mainAxisSpacing: 10,
                childAspectRatio: 0.6,
              ),
              itemCount: controller.products.length,
              itemBuilder: (BuildContext context, int index) {
                return ProductCardItem(
                  model: controller.products[index],
                );
              },
            ),
          );
        },
      ),
    );
  }
}
