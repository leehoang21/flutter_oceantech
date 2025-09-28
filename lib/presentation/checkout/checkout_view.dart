import 'package:flutter/material.dart';
import 'package:flutter_oceantech/controller/checkout_controller.dart';
import 'package:flutter_oceantech/presentation/widgets/card_custom.dart';
import 'package:flutter_oceantech/presentation/widgets/image_app.dart';
import 'package:get/get.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text("Checkout"),
          centerTitle: true,
        ),
        body: GetBuilder<CheckoutController>(
          builder: (controller) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: ListView(
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.delivery_dining,
                        color: Colors.green,
                        size: 24,
                      ),
                      SizedBox(width: 5),
                      Text(
                        "Delivery Address",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  CardCustom(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Address:",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(controller.address.fullAddress),
                            Text('Contact: ${controller.address.contact}'),
                          ],
                        ),
                        IconButton(
                          onPressed: () {
                            Get.defaultDialog(
                              barrierDismissible: false,
                              title: '',
                              radius: 15,
                              content: SizedBox(
                                width: Get.width,
                                child: const _UpdateAddressDialog(),
                              ),
                            );
                          },
                          icon: const Icon(Icons.edit),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  const Text(
                    "Shoping List",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  ...controller.products.map((e) {
                    return CardCustom(
                        child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppImageWidget(
                              bytes: e.image,
                              path: '',
                              width: Get.width / 3,
                              height: Get.width / 3,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  e.name,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  'Price: ${(e.price * e.quantity).toStringAsFixed(2)} VND',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  'Quantity: ${e.quantity}',
                                  style: const TextStyle(
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            )
                          ],
                        )
                      ],
                    ));
                  }),
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Total:",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${controller.totalPrice.toStringAsFixed(2)} VND',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  ElevatedButton(
                    onPressed: () {
                      controller.checkout();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      "Proceed to Payment",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ));
  }
}

class _UpdateAddressDialog extends StatefulWidget {
  const _UpdateAddressDialog();

  @override
  State<_UpdateAddressDialog> createState() => __UpdateAddressDialogState();
}

class __UpdateAddressDialogState extends State<_UpdateAddressDialog> {
  final TextEditingController controllerProvince = TextEditingController();
  final TextEditingController controllerCommune = TextEditingController();
  final TextEditingController controllerAddress = TextEditingController();
  final TextEditingController controllerContact = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(
                      labelText: 'Province',
                      border: OutlineInputBorder(),
                    ),
                    controller: controllerProvince,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(
                      labelText: 'Commune',
                      border: OutlineInputBorder(),
                    ),
                    controller: controllerCommune,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(
                      labelText: 'Address',
                      border: OutlineInputBorder(),
                    ),
                    controller: controllerAddress,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(
                      labelText: 'Contact',
                      border: OutlineInputBorder(),
                    ),
                    controller: controllerContact,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Get.back();
                Get.find<CheckoutController>().updateAddress(
                  address: controllerAddress.text.isEmpty
                      ? null
                      : controllerAddress.text,
                  commune: controllerCommune.text.isEmpty
                      ? null
                      : controllerCommune.text,
                  province: controllerProvince.text.isEmpty
                      ? null
                      : controllerProvince.text,
                  contact: controllerContact.text.isEmpty
                      ? null
                      : controllerContact.text,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                "Save",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
