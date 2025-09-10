// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

cutomer_register welcomeFromJson(String str) => cutomer_register.fromJson(json.decode(str));

String welcomeToJson(cutomer_register data) => json.encode(data.toJson());

class cutomer_register {
    String fullname;
    String phone;
    String email;
    String image;
    String password;

    cutomer_register({
        required this.fullname,
        required this.phone,
        required this.email,
        required this.image,
        required this.password,
    });

    factory cutomer_register.fromJson(Map<String, dynamic> json) => cutomer_register(
        fullname: json["fullname"],
        phone: json["phone"],
        email: json["email"],
        image: json["image"],
        password: json["password"],
    );

    Map<String, dynamic> toJson() => {
        "fullname": fullname,
        "phone": phone,
        "email": email,
        "image": image,
        "password": password,
    };
}