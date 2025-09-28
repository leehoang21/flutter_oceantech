import 'dart:convert';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_oceantech/models/address_model.dart';
import 'package:flutter_oceantech/models/user_model.dart';

class ProductModel {
  final String name;
  final String description;
  final double price;
  final Map<String, List<String>> attribute;
  final List<String> categories;
  final int quantity;
  final String uid;
  final List<Uint8List> images;
  final UserModel? owner;

  ProductModel({
    required this.name,
    required this.quantity,
    required this.description,
    required this.price,
    required this.attribute,
    required this.categories,
    this.uid = '',
    this.images = const [],
    this.owner,
  });

  Uint8List get image =>
      images.isNotEmpty ? images.first : Uint8List.fromList([]);

  factory ProductModel.fromReference(DocumentSnapshot snapshot) {
    if (snapshot.data() == null) {
      throw Exception;
    }
    final data = snapshot.data() as Map<String, dynamic>;

    return ProductModel.fromJson(
      {
        ...data,
        "uid": snapshot.id,
      },
    );
  }

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
        name: json["name"] ?? '',
        quantity: json["quantity"] is int
            ? json["quantity"]
            : int.tryParse(json["quantity"]?.toString() ?? '') ?? 0,
        description: json["description"] ?? '',
        price: json["price"] is num
            ? (json["price"] as num).toDouble()
            : double.tryParse(json["price"]?.toString() ?? '') ?? 0.0,
        attribute: Map<String, List<String>>.from((json["attribute"]
                    as Map<String, dynamic>?)
                ?.map((key, value) => MapEntry(
                    key, List<String>.from(value.map((e) => e.toString())))) ??
            {}),
        uid: json["uid"] ?? '',
        images:
            _convertBase64ToUint8List(json["images"] as List<dynamic>? ?? []),
        owner: json["owner"] != null ? UserModel.fromJson(json["owner"]) : null,
        categories: List<String>.from(
            json["categories"] ?? [].map((item) => item.toString()).toList()),
      );

  static List<Uint8List> _convertBase64ToUint8List(List<dynamic> images) {
    return images.map((item) {
      try {
        return Uint8List.fromList(base64Decode(item));
      } catch (e) {
        return Uint8List.fromList([]);
      }
    }).toList();
  }

  factory ProductModel.empty() => ProductModel(
        name: '',
        quantity: 0,
        description: '',
        price: 0.0,
        attribute: {},
        uid: '',
        images: [],
        owner: null,
        categories: [],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "quantity": quantity,
        "description": description,
        "price": price,
        "attribute": attribute,
        "images": images.map((item) {
          String base64Image = base64Encode(item);
          return base64Image;
        }).toList(),
        "owner": owner?.copyWith(address: AddressModel.empty()).toJson(),
        "categories": categories,
      };

  @override
  String toString() {
    return 'ProductModel{ name: $name, quantity: $quantity, description: $description, price: $price, attribute: $attribute, images: $images, owner: $owner, categories: $categories}';
  }

  ProductModel copyWith({
    String? name,
    int? quantity,
    String? description,
    double? price,
    Map<String, List<String>>? attribute,
    List<Uint8List>? images,
    String? uid,
    UserModel? owner,
    List<String>? categories,
  }) {
    return ProductModel(
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      description: description ?? this.description,
      price: price ?? this.price,
      attribute: attribute ?? this.attribute,
      uid: uid ?? this.uid,
      images: images ?? this.images,
      owner: owner ?? this.owner,
      categories: categories ?? this.categories,
    );
  }
}
