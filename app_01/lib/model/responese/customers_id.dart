// To parse this JSON data, do
//
//     final customersId = customersIdFromJson(jsonString);

import 'dart:convert';

CustomersId customersIdFromJson(String str) => CustomersId.fromJson(json.decode(str));

String customersIdToJson(CustomersId data) => json.encode(data.toJson());

class CustomersId {
    int idx;
    String fullname;
    String phone;
    String email;
    String image;

    CustomersId({
        required this.idx,
        required this.fullname,
        required this.phone,
        required this.email,
        required this.image,
    });

    factory CustomersId.fromJson(Map<String, dynamic> json) => CustomersId(
        idx: json["idx"],
        fullname: json["fullname"],
        phone: json["phone"],
        email: json["email"],
        image: json["image"],
    );

    Map<String, dynamic> toJson() => {
        "idx": idx,
        "fullname": fullname,
        "phone": phone,
        "email": email,
        "image": image,
    };
}