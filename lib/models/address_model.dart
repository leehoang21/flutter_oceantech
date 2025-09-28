class AddressModel {
  final String address;
  final String province;
  final String commune;
  final String contact;

  AddressModel({
    required this.address,
    required this.province,
    required this.commune,
    required this.contact,
  });

  String get fullAddress => '$address, $commune, $province';

  factory AddressModel.fromJson(Map<String, dynamic> json) => AddressModel(
        address: json["address"] ?? '',
        province: json["province"] ?? '',
        commune: json["commune"] ?? '',
        contact: json["contact"] ?? '',
      );

  factory AddressModel.empty() => AddressModel(
        address: '',
        province: '',
        commune: '',
        contact: '',
      );

  Map<String, dynamic> toJson() => {
        "address": address,
        "province": province,
        "commune": commune,
        "contact": contact,
      };

  @override
  String toString() {
    return 'AddressModel(address: $address,  province: $province, commune: $commune, contact: $contact)';
  }

  AddressModel copyWith({
    String? address,
    String? province,
    String? commune,
    String? contact,
  }) {
    return AddressModel(
      address: address ?? this.address,
      province: province ?? this.province,
      commune: commune ?? this.commune,
      contact: contact ?? this.contact,
    );
  }
}
