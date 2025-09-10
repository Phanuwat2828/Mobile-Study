import 'package:app_01/pages/login.dart';
import 'package:app_01/pages/profile.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:app_01/config/config.dart';
import 'package:app_01/pages/trip.dart';
import 'package:app_01/model/responese/TripsGetResponse.dart';

class CardTrip extends StatelessWidget {
  final String title;
  final String img;
  final String country;
  final int datetime;
  final int price;
  final int idx;




  const CardTrip(
    this.idx,
    this.title,
    this.img,
    this.country,
    this.datetime,
    this.price, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 15.0),
      child: Card(
        clipBehavior: Clip.antiAlias,
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: Image.network(
                      img,
                      width: 150,
                      height: 100,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return SizedBox(
                          width: 150,
                          height: 100,
                          child: Center(
                            child: CircularProgressIndicator(
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                  : null,
                            ),
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return const SizedBox(
                          width: 150,
                          height: 100,
                          child: Icon(Icons.error, color: Colors.red),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(country, style: const TextStyle(fontSize: 16)),
                        const SizedBox(height: 4),
                        Text(
                          datetime.toString(),
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          price.toString(),
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.green[700],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: FilledButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                builder: (context) =>
                                  TripPage(
                                    idx: idx),
                                ));
                            },
                            style: FilledButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 10,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text("รายละเอียดเพิ่มเติม"),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ShowtripPage extends StatefulWidget {
    final int customer_id;
  const ShowtripPage({super.key, required this.customer_id});

  @override
  State<ShowtripPage> createState() => _ShowtripPageState();
}

class _ShowtripPageState extends State<ShowtripPage>
  

  with SingleTickerProviderStateMixin {
  List<String> zone = [
    "เอเชีย",
    "ยุโรป",
    "อาเซียน",
    "ประเทศไทย",
    "เอเชียตะวันออกเฉียงใต้",
  ];
  List<TripsGetResponse> tripsGetResponse = [];
  List<TripsGetResponse> tripsGetResponseShow = [];
  late Future<void> loadData;
  String API_ENDPOINT = "";
  int customer_id = 0;
  

  @override
  void initState() {
    super.initState();
    loadData = getTrips();
  }

  Future<void> getTrips() async {
    await Configuration.getConfig().then((config) {
      API_ENDPOINT = config['apiEndPoint'];
    });
    var response = await http.get(Uri.parse("$API_ENDPOINT/trips"));
    tripsGetResponse = tripsGetResponseFromJson(response.body);
    tripsGetResponseShow = tripsGetResponse;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text("รายการทริป"),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        actions: [
          PopupMenuButton(onSelected: (value) {
            if (value == 'logout') {
               Navigator.push(context, MaterialPageRoute(builder: (context)=> LoginPage()));
            } else if (value == 'profile') {
               Navigator.push(context, MaterialPageRoute(builder: (context)=> Profile(idx: widget.customer_id)));
            }
          }, 
          itemBuilder: (context) {
            return [
              const PopupMenuItem(value: 'logout', child: Text('Logout')),
              const PopupMenuItem(value: 'profile', child: Text('Profile')),
            ];
          })
        ],
      ),
      body:
          // Load data from API
          FutureBuilder(
            future: loadData,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                //waitting
                return Center(child: CircularProgressIndicator());
              }
              // done
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15.0,
                      vertical: 8.0,
                    ),
                    child: Text(
                      "ปลายทาง",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          FilledButton(
                            onPressed: () {
                              setState(() {
                                tripsGetResponseShow = tripsGetResponse;
                              });
                            },
                            child: Text("ทั้งหมด"),
                          ),
                          ...zone.map((z) {
                            return FilledButton(
                              onPressed: () {
                                List<TripsGetResponse> resultTrip = [];
                                for (var trip in tripsGetResponse) {
                                  if (trip.destinationZone == z) {
                                    resultTrip.add(trip);
                                  }
                                }
                                setState(() {
                                  tripsGetResponseShow = resultTrip;
                                });
                              },
                              child: Text(z),
                            );
                          }).toList(),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: ListView(
                      children: tripsGetResponseShow.map((e) {
                        return CardTrip(
                          e.idx,
                          e.name,
                          e.coverimage,
                          e.country,
                          e.duration,
                          e.price,
                        );
                      }).toList(),
                    ),
                  ),
                ],
              );
            },
          ),
    );
  }
}