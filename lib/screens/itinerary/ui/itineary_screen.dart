import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_travel_planner/controller/getxController.dart';
import 'package:smart_travel_planner/datas/allDatas.dart';
import 'package:smart_travel_planner/models/mainCardModel.dart';
import 'package:smart_travel_planner/screens/itinerary/functions/itineraryController.dart';
import 'package:smart_travel_planner/screens/place_Details/ui/place_Details_Screen.dart';

class ItineraryScreen extends StatefulWidget {
  const ItineraryScreen({super.key});

  @override
  State<ItineraryScreen> createState() => _ItineraryScreenState();
}

class _ItineraryScreenState extends State<ItineraryScreen> {
  SharedPreferences? pref;
  final gtx = Get.put(Getx());
  bool isLoad = true;
  @override
  void initState() {
    getData();
    // TODO: implement initState
    super.initState();
  }

  void getData() async {
    pref = await SharedPreferences.getInstance();

    var itinerary = pref?.getString('itinerary');
    gtx.itinerayList.value = await Itinerarycontroller.loadDatas(itinerary);
    if (mounted) {
      setState(() {
        isLoad = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Get ready for adventure',
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Start Your Journey from now',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            ),
          ],
        ),
      ),
      body: isLoad
          ? Center(child: CircularProgressIndicator(color: Colors.black))
          : gtx.itinerayList.isEmpty
          ? Center(child: Image.asset('assets/no-data.png', scale: 5))
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // _buildDaySelector(),
                Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Text(
                    DateFormat('dd MMM yyyy').format(DateTime.now()),
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A237E),
                    ),
                  ),
                ),
                Obx(
                  () => Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      itemCount: gtx.itinerayList.length,
                      itemBuilder: (context, index) {
                        log(gtx.itinerayList[index].date);
                        return Container(
                          margin: EdgeInsets.only(bottom: 10),
                          // padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                          ),
                          child: Column(
                            children: [
                              Container(
                                height: 100,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(10),
                                  ),
                                  image: DecorationImage(
                                    image: NetworkImage(
                                      gtx.itinerayList[index].placeImage,
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                  color: Colors.white,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: 60,
                                      child: Center(
                                        child: CircleAvatar(
                                          // padding: EdgeInsets.all(10),
                                          child: Icon(
                                            Icons.location_history_rounded,
                                            color: Color(0xFF1976D2),
                                            size: 20,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            gtx.itinerayList[index].placeName,
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 18,
                                              color: Color(0xFF263238),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          Text(
                                            '${gtx.itinerayList[index].city}, ${gtx.itinerayList[index].country}',
                                            style: TextStyle(
                                              color: Colors.blueGrey,
                                              fontSize: 14,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            maxLines: 2,
                                          ),
                                          Text(
                                            DateFormat('dd MMM yyyy').format(
                                              DateTime.parse(
                                                gtx.itinerayList[index].date,
                                              ),
                                            ),

                                            style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 14,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            maxLines: 2,
                                          ),
                                          Row(
                                            mainAxisAlignment: .end,
                                            spacing: 10,
                                            children: [
                                              ElevatedButton(
                                                onPressed: () {
                                                  Get.to(
                                                    () => PlaceDetailsScreen(
                                                      datas: gtx
                                                          .itinerayList[index],
                                                    ),
                                                    transition: Transition.fade,
                                                  );
                                                },
                                                style: ElevatedButton.styleFrom(
                                                  elevation: 0,
                                                  backgroundColor: Colors.blue,
                                                  foregroundColor: Colors.white,
                                                ),
                                                child: Text('View'),
                                              ),

                                              ElevatedButton(
                                                onPressed: () async {
                                                  await Itinerarycontroller.deleteCard(
                                                    gtx.itinerayList[index],
                                                  ).whenComplete(() {
                                                    gtx.itinerayList.removeAt(
                                                      index,
                                                    );
                                                    pref?.setString(
                                                      'itinerary',
                                                      jsonEncode(
                                                        gtx.itinerayList,
                                                      ),
                                                    );
                                                  });
                                                },
                                                style: ElevatedButton.styleFrom(
                                                  elevation: 0,
                                                  backgroundColor:
                                                      const Color.fromARGB(
                                                        37,
                                                        255,
                                                        82,
                                                        82,
                                                      ),
                                                  foregroundColor: Colors.red,
                                                ),
                                                child: Text('Remove'),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
