import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_oceantech/controller/product_controller.dart';
import 'package:flutter_oceantech/models/product_model.dart';
import 'package:get/get.dart';

import '../widgets/card_custom.dart';
import '../widgets/image_app.dart';

class ProductCardItem extends StatelessWidget {
  const ProductCardItem({
    super.key,
    required this.model,
  });
  final ProductModel model;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 20,
        right: 20,
        bottom: 10,
      ),
      child: InkWell(
        child: _postDetail(context, model),
        onTap: () {
          Get.find<ProductController>().navigatedToDetail(model);
        },
      ),
    );
  }

  CardCustom _postDetail(BuildContext context, ProductModel model) {
    return CardCustom(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          AppImageWidget(
            bytes: model.images.isNotEmpty
                ? model.images.first
                : Uint8List.fromList([]),
            path: '',
            fit: BoxFit.cover,
            height: MediaQuery.of(context).size.width / 4,
            width: double.infinity,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  Text(
                    model.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: Text(
                      model.description,
                      maxLines: 2,
                      style: TextStyle(
                        fontSize: 14,
                        decorationStyle: TextDecorationStyle.dotted,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '${model.price.toStringAsFixed(2)} VND',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
