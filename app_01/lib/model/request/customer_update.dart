import 'dart:convert';

CustomerUpdate customerUpdateFromJson(String str) => CustomerUpdate.fromJson(json.decode(str));

String customerUpdateToJson(CustomerUpdate data) => json.encode(data.toJson());

class CustomerUpdate {
    String fullname;
    String phone;
    String email;
    String image;

    CustomerUpdate({
        required this.fullname,
        required this.phone,
        required this.email,
        required this.image,
    });

    factory CustomerUpdate.fromJson(Map<String, dynamic> json) => CustomerUpdate(
        fullname: json["fullname"],
        phone: json["phone"],
        email: json["email"],
        image: json["image"],
    );

    Map<String, dynamic> toJson() => {
        "fullname": fullname,
        "phone": phone,
        "email": email,
        "image": image,
    };
}