import 'dart:convert';
import 'dart:developer';

import 'package:app_01/model/request/customer_login.dart';
import 'package:app_01/model/responese/customer_login.dart';
import 'package:app_01/pages/register.dart';
import 'package:app_01/pages/showtrip.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:app_01/config/config.dart';

class LoginPage extends StatefulWidget {
  LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String text = "";
  int count_login = 0;
  TextEditingController phone = TextEditingController();
  TextEditingController password = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login Page'),
      ),
      body: SizedBox(
        // Query media info of current page (context)
        width: MediaQuery.of(context).size.width,
        child: Column(
          children: [
            Image.asset("assets/login.jpg"),
  
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
                Padding(padding: EdgeInsets.only(right: 0,left: 8,top: 20),
                    child: Text("หมายเลขโทรศัพท์"),
                )
                ,

                Padding(padding: EdgeInsets.all(10.0),
                
                  child:  TextField(
                    controller: phone,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(border: OutlineInputBorder(
                        borderSide: BorderSide(width: 1)
                    )),
                  ),
            )
              ],
            )
            
           ,
           Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
                Padding(padding: EdgeInsets.only(right: 0,left: 8,top: 10),
                    child: Text("รหัสผ่าน"),
                )
                ,

                Padding(padding: EdgeInsets.all(10.0),
                  child:  TextField(
                    controller: password,
                    obscureText: true
                    ,
                    decoration: InputDecoration(border: OutlineInputBorder(
                        borderSide: BorderSide(width: 1)
                    )),
                  ),
            )
              ],
            )
           ,
           
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  
                  TextButton(onPressed: ()=> register(), child: const Text('ลงทะเบียนไหม่')),
                  FilledButton(onPressed: ()=> login(), child: const Text('เข้าสู่ระบบ'))
                ],
                
                  
            
              ),
              
              
              
            )
            ,
            Text(text)
          
          ],
        ),
      ),
    );
  }

  String API_ENDPOINT = "";
  void login() async{
     await Configuration.getConfig().then((config) {
        API_ENDPOINT = config['apiEndPoint'];
      });
    // var data = {"phone":"0817399999","password":"1111"};
    Welcome customer_request = Welcome(phone: phone.text, password: password.text);
    http.post(Uri.parse("${API_ENDPOINT}/customers/login"),
      headers: {"Content-Type": "application/json; charset=utf-8"},
      body: jsonEncode(customer_request)
    ).then(
      (value) {
        CustomerLoginPostResponse customer_responese = customerLoginPostResponseFromJson(value.body);
        log(customer_responese.customer.fullname);
        Navigator.push(context, MaterialPageRoute(builder: (context)=> ShowtripPage(customer_id: customer_responese.customer.idx)));
      },
    ).catchError((error) {
      log('Error $error');
    });
   
  }

  void register(){
    Navigator.push(context, MaterialPageRoute(builder: (context)=> RegisterPage()));
  }
}
