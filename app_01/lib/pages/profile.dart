
import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:app_01/model/responese/customers_id.dart';
import 'package:app_01/config/config.dart';
import 'package:http/http.dart' as http;


class Profile extends StatefulWidget {
  int idx = 0;
  Profile({super.key, required this.idx});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(future: loadDataAsync(), builder: (context, snapshot) {
      if (!snapshot.hasData) {
        return const CircularProgressIndicator();
      }
      final customers_show = snapshot.data!;
      return Scaffold(
        body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250.0,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                'โปรไฟล์ของฉัน',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20.0,
                  shadows: [
                    Shadow(
                      offset: const Offset(1, 1),
                      blurRadius: 3.0,
                      color: Colors.black.withOpacity(0.7),
                    ),
                  ],
                ),
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Colors.blue, Colors.purple],
                  ),
                ),
              ),
            ),
            actions: [
              PopupMenuButton(onSelected: (value){
                if(value == "delete id"){
                  delete_user();
                }
              }, itemBuilder: (BuildContext context) {
                return [
                  const PopupMenuItem(
                    value: "delete id",
                    child: Text("Delete ID"),
                  ),
                ];
              },)
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  // ส่วนแสดงรูปโปรไฟล์
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        width: 150,
                        height: 150,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.blue,
                            width: 4,
                          ),
                        ),
                        child: ClipOval(
                          child: Image.network(
                            customers_show.image as String,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: Colors.grey[300],
                                child: const Icon(
                                  Icons.person,
                                  size: 80,
                                  color: Colors.grey,
                                ),
                              );
                            },
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Center(
                                child: CircularProgressIndicator(
                                  value: loadingProgress.expectedTotalBytes != null
                                      ? loadingProgress.cumulativeBytesLoaded /
                                          loadingProgress.expectedTotalBytes!
                                      : null,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.camera_alt,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // ชื่อผู้ใช้
                  Text(
                    customers_show.fullname,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // ID ผู้ใช้
                  Text(
                    "ID: ${customers_show.idx}",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 32),
                  // การ์ดข้อมูลผู้ใช้
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          _buildInfoRow(
                            icon: Icons.phone,
                            title: "เบอร์โทรศัพท์",
                            value: customers_show.phone as String,
                          ),
                          const Divider(height: 30),
                          _buildInfoRow(
                            icon: Icons.email,
                            title: "อีเมล",
                            value: customers_show.email as String,
                          ),
                          const Divider(height: 30),
                          _buildInfoRow(
                            icon: Icons.location_on,
                            title: "ที่อยู่",
                            value: "ยังไม่ได้กำหนด",
                            isEditable: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  // การ์ดเมนูการตั้งค่า
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      children: [
                        _buildMenuButton(
                          icon: Icons.notifications,
                          title: "การแจ้งเตือน",
                          
                          onTap: () {},
                        ),
                        _buildMenuButton(
                          icon: Icons.edit,
                          title: "update ข้อมูล",
                          
                          onTap: () {update_user( customers_show);},
                        ),
                      
                        const Divider(height: 1, indent: 16),
                        _buildMenuButton(
                          icon: Icons.security,
                          title: "ความเป็นส่วนตัว",
                          
                          onTap: () {},
                        ),
                        const Divider(height: 1, indent: 16),
                        _buildMenuButton(
                          icon: Icons.help,
                          title: "ช่วยเหลือ",
                        
                          onTap: () {},
                        ),
                        const Divider(height: 1, indent: 16),
                        _buildMenuButton(
                          icon: Icons.logout,
                          title: "ออกจากระบบ",
                          
                          onTap: () {},
                          isLogout: true,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
      );
    });
  }

  String API_ENDPOINT = '';
  void update_user(dynamic customersId) async {
    await Configuration.getConfig().then((config) {
      API_ENDPOINT = config['apiEndPoint'];
    });
    API_ENDPOINT = API_ENDPOINT+"/customers/${widget.idx}";
      try{
        var res  = await http.put(
        Uri.parse(API_ENDPOINT),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "fullname": customersId.fullname,
          "phone": customersId.phone,
          "email": customersId.email,
          "image": customersId.image,
        }),
      );
      log(res.body);
      var response = jsonDecode(res.body);
      log(response['message']);
    }catch(e){
      log(e.toString());
    }
    
  }

  void delete_user() async {
    await Configuration.getConfig().then((config) {
      API_ENDPOINT = config['apiEndPoint'];
    });
    API_ENDPOINT = API_ENDPOINT+"/customers/${widget.idx}";
      try{
        var res  = await http.delete(
        Uri.parse(API_ENDPOINT),
        headers: {"Content-Type": "application/json"},
      );
      log(res.body);
      var response = jsonDecode(res.body);
      log(response['message']);
    }catch(e){
      log(e.toString());
    }
    
  }

  Future<CustomersId> loadDataAsync() async {
    await Configuration.getConfig().then((config) {
      API_ENDPOINT = config['apiEndPoint'];
    });
    var res = await http.get(Uri.parse('$API_ENDPOINT/customers/${widget.idx}'));
    return customersIdFromJson(res.body);
  }
  Widget _buildInfoRow({
    required IconData icon,
    required String title,
    required String value,
    bool isEditable = false,
  }) {
    return Row(
      children: [
        Icon(icon, color: Colors.blue),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        if (isEditable)
          IconButton(
            icon: const Icon(Icons.edit, size: 20),
            onPressed: () {
              // ใส่การแก้ไขข้อมูลที่นี่
            },
          ),
      ],
    );
  }

  Widget _buildMenuButton({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isLogout = false,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: isLogout ? Colors.red : Colors.blue,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isLogout ? Colors.red : Colors.black,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}