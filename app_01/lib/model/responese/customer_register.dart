// To parse this JSON data, do
//
//     final welcome = welcomeFromJson(jsonString);

import 'dart:convert';

customer_register_res welcomeFromJson_01(String str) => customer_register_res.fromJson(json.decode(str));

String welcomeToJson_01(customer_register_res data) => json.encode(data.toJson());

class customer_register_res {
    String message;
    int id;

    customer_register_res({
        required this.message,
        required this.id,
    });

    factory customer_register_res.fromJson(Map<String, dynamic> json) => customer_register_res(
        message: json["message"],
        id: json["id"],
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "id": id,
    };
}