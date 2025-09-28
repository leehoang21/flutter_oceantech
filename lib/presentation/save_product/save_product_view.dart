import 'package:flutter/material.dart';
import 'package:flutter_oceantech/controller/save_product_controller.dart';
import 'package:flutter_oceantech/presentation/save_product/widgets/attribute_textfiled_widget.dart';
import 'package:flutter_oceantech/presentation/save_product/widgets/product_image_widget/product_image_widget.dart';
import 'package:get/get.dart';
import '../../common/utils.dart';
import '../../models/product_model.dart';
import '../widgets/text_button.dart';
import '../widgets/text_filed_widget.dart';
import '../widgets/textfield_tags/controller.dart';
import '../widgets/textfield_tags/textfield_tags.dart';
import 'widgets/product_image_widget/product_image_controller.dart';

class SaveProductScreen extends StatefulWidget {
  const SaveProductScreen({super.key});

  @override
  State<SaveProductScreen> createState() => _SaveProductScreenState();
}

class _SaveProductScreenState extends State<SaveProductScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final StringTagController categoriesController = StringTagController();
  final SaveProductImageController imagesController =
      SaveProductImageController();
  List<(TextEditingController, StringTagController<String>)>
      attributesController = [];
  late final ProductModel _product;

  @override
  void initState() {
    if (!isNullEmpty(Get.arguments) && Get.arguments['product'] != null) {
      _product = Get.arguments['product'] as ProductModel;
      nameController.text = _product.name;
      quantityController.text = _product.quantity.toString();
      descriptionController.text = _product.description;
      priceController.text = _product.price.toString();
      imagesController.init(_product.images);
    } else {
      _product = ProductModel.empty();
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Products"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(
                height: 30,
              ),
              TextFieldWidget(
                controller: nameController,
                hintText: "name",
              ),
              const SizedBox(
                height: 10,
              ),
              TextFieldWidget(
                  controller: quantityController,
                  hintText: "quantity",
                  keyboardType: TextInputType.number),
              const SizedBox(
                height: 10,
              ),
              TextFieldWidget(
                controller: descriptionController,
                hintText: "description",
              ),
              const SizedBox(
                height: 10,
              ),
              TextFieldWidget(
                  controller: priceController,
                  hintText: "price",
                  keyboardType: TextInputType.number),
              const SizedBox(
                height: 10,
              ),
              TextfieldTags(
                initTags: _product.categories,
                controller: categoriesController,
                hintText: 'Categories',
              ),
              const SizedBox(
                height: 10,
              ),
              AttributeTextfiledWidget(
                initAttributes: _product.attribute.entries
                    .map((e) => (e.key, e.value))
                    .toList(),
                onChanged: (value) {
                  attributesController = value;
                },
              ),
              const SizedBox(
                height: 10,
              ),
              SaveProductImageWidget(
                controller: imagesController,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                ),
                child: TextButtonWidget(
                  onPressed: () async {
                    await Get.find<SaveProductController>().saveProduct(
                      name: nameController.text,
                      quantity: quantityController.text,
                      description: descriptionController.text,
                      price: priceController.text,
                      attribute: attributesController.asMap().map(
                          (key, value) =>
                              MapEntry(value.$1.text, value.$2.getTags ?? [])),
                      categories: categoriesController.getTags ?? [],
                      images: imagesController.photos,
                      uid: _product.uid,
                    );
                  },
                  title: "Save product",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
