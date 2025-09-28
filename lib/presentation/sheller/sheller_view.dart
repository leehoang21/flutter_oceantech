import 'package:flutter/material.dart';
import 'package:flutter_oceantech/presentation/widgets/image_app.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import '../../controller/sheller_controller.dart';
import '../routes.dart';

class ShellerScreen extends StatelessWidget {
  const ShellerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sheller"),
        centerTitle: true,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          Get.toNamed(RouteList.saveProduct);
        },
        child: const Icon(
          Icons.add,
          size: 30,
        ),
      ),
      body: GetBuilder<ShellerController>(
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
                          controller.delete(controller.products[index]);
                        },
                        backgroundColor: const Color(0xFFFE4A49),
                        foregroundColor: Colors.white,
                        icon: Icons.delete,
                        label: 'Delete',
                      ),
                    ],
                  ),
                  startActionPane: ActionPane(
                    motion: const ScrollMotion(),
                    children: [
                      SlidableAction(
                        onPressed: (_) {
                          Get.toNamed(
                            RouteList.saveProduct,
                            arguments: {
                              'product': controller.products[index],
                            },
                          );
                        },
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        icon: Icons.edit,
                        label: 'Edit',
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      AppImageWidget(
                        path: '',
                        bytes: controller.products[index].image,
                        width: 80,
                        height: 80,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(controller.products[index].name),
                          Text('${controller.products[index].price} VND'),
                          Text(
                              'Caterories: ${controller.products[index].categories.join(', ')}'),
                        ],
                      ),
                    ],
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
