import 'package:flutter/cupertino.dart';
import 'package:flutter_oceantech/presentation/save_product/widgets/product_image_widget/product_image_controller.dart';
import 'package:get/get.dart';

class ActionSheetProductImage extends StatelessWidget {
  const ActionSheetProductImage({
    super.key,
    required this.controller,
  });
  final SaveProductImageController controller;

  @override
  Widget build(BuildContext context) {
    return CupertinoActionSheet(
      cancelButton: CupertinoActionSheetAction(
        onPressed: () {
          Get.back();
        },
        child: const Text(
          'Cancel',
        ),
      ),
      actions: [
        CupertinoActionSheetAction(
          onPressed: () async {
            await controller.openGallery();
            Get.back();
          },
          child: const Text(
            'gallery',
          ),
        ),
        CupertinoActionSheetAction(
          onPressed: () async {
            await controller.openCamera();
            Get.back();
          },
          child: const Text(
            'camera',
          ),
        ),
      ],
    );
  }
}
