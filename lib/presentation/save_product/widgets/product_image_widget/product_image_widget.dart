import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/image_app.dart';
import 'action_sheet_widget.dart';
import 'product_image_controller.dart';

class SaveProductImageWidget extends StatefulWidget {
  const SaveProductImageWidget({super.key, required this.controller});
  final SaveProductImageController controller;

  @override
  State<SaveProductImageWidget> createState() => _SaveProductImageWidgetState();
}

class _SaveProductImageWidgetState extends State<SaveProductImageWidget> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<SaveProductImageController>(
      init: widget.controller,
      builder: (controller) {
        final photos = controller.photos;
        final length = photos.length;
        return GridView.count(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          crossAxisCount: 3,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: List.generate(length + 1, (index) {
            if (index == length) {
              return InkWell(
                onTap: () {
                  _addPhoto();
                },
                child: Container(
                  width: 100,
                  height: 100,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(
                      Radius.circular(24),
                    ),
                  ),
                  child: const Icon(Icons.photo_camera_back, size: 24),
                ),
              );
            } else {
              return ClipRRect(
                borderRadius: const BorderRadius.all(
                  Radius.circular(24),
                ),
                child: AppImageWidget(
                  path: '',
                  bytes: photos[index],
                  fit: BoxFit.fill,
                  width: 100,
                  height: 100,
                ),
              );
            }
          }),
        );
      },
    );
  }

  void _addPhoto() async {
    return await showCupertinoModalPopup(
      context: context,
      builder: (_) {
        return ActionSheetProductImage(controller: widget.controller);
      },
    );
  }
}
