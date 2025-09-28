import 'package:flutter_oceantech/models/product_model.dart';

class CartModel {
  final List<ProductModel> products;

  CartModel({
    this.products = const [],
  });

  factory CartModel.empty() {
    return CartModel(
      products: [],
    );
  }

  Map<String, dynamic> toJson() => {
        "products": products.map((x) => x.toJson()).toList(),
      };

  factory CartModel.fromJson(Map<String, dynamic> json) => CartModel(
        products: json["products"] == null
            ? []
            : List<ProductModel>.from(
                json["products"].map((x) => ProductModel.fromJson(x))),
      );

  @override
  String toString() {
    return 'CartModel{ products: $products}';
  }

  CartModel copyWith({
    List<ProductModel>? products,
  }) {
    return CartModel(
      products: products ?? this.products,
    );
  }
}
