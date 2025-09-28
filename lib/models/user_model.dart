import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_oceantech/models/address_model.dart';

class UserModel {
  final String email;
  final AddressModel address;
  final String uid;

  UserModel({
    required this.email,
    required this.address,
    required this.uid,
  });

  factory UserModel.fromReference(DocumentSnapshot snapshot) {
    if (snapshot.data() == null) {
      throw Exception;
    }
    final data = snapshot.data() as Map<String, dynamic>;

    return UserModel.fromJson(
      {
        ...data,
        "uid": snapshot.id,
      },
    );
  }

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        email: json["email"] ?? '',
        address: AddressModel.fromJson(json["address"] ?? {}),
        uid: json["uid"] ?? '',
      );

  factory UserModel.empty() => UserModel(
        email: '',
        address: AddressModel.empty(),
        uid: '',
      );

  Map<String, dynamic> toJson() => {
        "email": email,
        "address": address.toJson(),
      };

  @override
  String toString() {
    return 'UserModel{email: $email,  address: $address}';
  }

  UserModel copyWith({
    String? email,
    AddressModel? address,
    int? status,
  }) {
    return UserModel(
      email: email ?? this.email,
      address: address ?? this.address,
      uid: uid,
    );
  }
}
