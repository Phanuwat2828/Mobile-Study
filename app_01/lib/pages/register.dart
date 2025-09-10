import 'dart:convert';
import 'dart:developer';

import 'package:app_01/model/request/cutomer_register.dart';
import 'package:app_01/model/responese/customer_register.dart';
import 'package:app_01/pages/login.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:app_01/config/config.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => RegisterPageState();
}

class RegisterPageState extends State<RegisterPage> {

  TextEditingController name = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController password_confirm = TextEditingController();
  String API_ENDPOINT = "";
  Widget _buildTextField(TextEditingController text,String label, TextInputType type) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label),
          SizedBox(height: 8),
          TextField(
            controller: text,
            keyboardType: type,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
    );
  }

  register() async {
    if(password.text==password_confirm.text){
        await Configuration.getConfig().then((config) {
          API_ENDPOINT = config['apiEndPoint'];
        });
        cutomer_register data = cutomer_register(fullname: name.text, phone: phone.text, email: email.text, image: '', password: password.text);
        print("${Configuration.getConfig()}");
        http.post(Uri.parse("${API_ENDPOINT}/customers"),
          headers: {"Content-Type": "application/json; charset=utf-8"},
          body: jsonEncode(data)

        ).then(
          (value){
            customer_register_res res = welcomeFromJson_01(value.body);
            if(value.statusCode == 200){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> LoginPage()));
            }
          
          },
        ).catchError((error){
          log(error);
        });

    }else{

    }
  }
  loginpage(){
    Navigator.push(context, MaterialPageRoute(builder: (context)=> LoginPage()));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Register"),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTextField(name,"ชื่อนามสกุล", TextInputType.text),
              _buildTextField(phone,"หมายเลขโทรศัพท์", TextInputType.phone),
              _buildTextField(email,"อีเมล", TextInputType.emailAddress),
              _buildTextField(password,"รหัสผ่าน", TextInputType.visiblePassword),
              _buildTextField(password_confirm,"ยืนยันรหัสผ่าน", TextInputType.visiblePassword),
              Center(child:    FilledButton(onPressed: ()=> register(), child: const Text('สมัครสมาชิก')),),
              Row( 
                mainAxisAlignment:MainAxisAlignment.spaceBetween,
                children: [
                  Text("หากมีบัญชีอยู่แล้ว"),
                  TextButton(onPressed: ()=> register(), child: const Text('เข้าสุ่ระบบ')),
                 
                ],)
            ],
            
          ),
          
        ),
      ),
    );
  }
}