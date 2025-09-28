import 'package:flutter/material.dart';
import 'package:flutter_oceantech/presentation/widgets/image_app.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';

import '../../controller/cart_controller.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cart"),
        centerTitle: true,
      ),
      bottomNavigationBar: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 15),
          backgroundColor: Colors.green,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(0),
          ),
        ),
        onPressed: () {
          Get.find<CartController>().checkout();
        },
        child: const Text(
          'Checkout',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
      body: GetBuilder<CartController>(
        builder: (controller) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 20),
              itemCount: controller.products.length,
              itemBuilder: (BuildContext context, int index) {
                return Slidable(
                  endActionPane: ActionPane(
                    motion: const ScrollMotion(),
                    children: [
                      SlidableAction(
                        onPressed: (_) {
                          controller.delete(controller.products[index].$2);
                        },
                        backgroundColor: const Color(0xFFFE4A49),
                        foregroundColor: Colors.white,
                        icon: Icons.delete,
                        label: 'Delete',
                      ),
                    ],
                  ),
                  child: CheckboxListTile(
                    value: controller.products[index].$1,
                    title: Row(
                      children: [
                        AppImageWidget(
                          bytes: controller.products[index].$2.image,
                          path: '',
                          width: 80,
                          height: 80,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(controller.products[index].$2.name),
                            Text('${controller.products[index].$2.price} VND'),
                          ],
                        ),
                      ],
                    ),
                    onChanged: (value) {
                      controller.toggleSelect(index);
                    },
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
