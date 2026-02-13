import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_travel_planner/controller/getxController.dart';
import 'package:smart_travel_planner/screens/explore/ui/explore_screen.dart';
import 'package:smart_travel_planner/screens/place_Details/ui/place_Details_Screen.dart';
import 'package:smart_travel_planner/screens/saved/functions/savedController.dart';

class SavedPlaces extends StatefulWidget {
  const SavedPlaces({super.key});

  @override
  State<SavedPlaces> createState() => _SavedPlacesState();
}

class _SavedPlacesState extends State<SavedPlaces> {
  final gtx = Get.put(Getx());
  SharedPreferences? pref;
  bool isLoad = true;
  @override
  void initState() {
    getData();
    // TODO: implement initState
    super.initState();
  }

  void getData() async {
    pref = await SharedPreferences.getInstance();
    var data = pref?.getString('liked');
    gtx.likedList.value = await Savedcontroller.loadDatas(data);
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
        title: Text(
          'Saved Trips',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: isLoad
          ? Center(child: CircularProgressIndicator(color: Colors.black))
          : gtx.likedList.isEmpty
          ? Center(
              child: Text(
                'No Saved Places..',
                style: TextStyle(color: Colors.black, fontSize: 20),
              ),
            )
          : Column(
              children: [
                Obx(
                  () => Expanded(
                    child: ListView.builder(
                      itemCount: gtx.likedList.length,
                      padding: EdgeInsets.all(10),
                      itemBuilder: (context, index) {
                        return Container(
                          margin: EdgeInsets.only(bottom: 20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 10,
                                offset: Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Stack(
                                children: [
                                  Container(
                                    height: 200,
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: NetworkImage(
                                          gtx.likedList[index].placeImage,
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                      borderRadius: BorderRadius.vertical(
                                        top: Radius.circular(20),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 15,
                                    right: 15,
                                    child: IconButton(
                                      style: ButtonStyle(
                                        backgroundColor: WidgetStatePropertyAll(
                                          Colors.white38,
                                        ),
                                      ),
                                      onPressed: () async {
                                        await Savedcontroller.deleteCard(
                                          gtx.likedList[index],
                                        ).whenComplete(() {
                                          gtx.likedList.removeAt(index);
                                          pref?.setString(
                                            'liked',
                                            jsonEncode(gtx.likedList),
                                          );
                                        });
                                      },
                                      icon: Icon(
                                        Icons.favorite_outlined,
                                        color: Colors.red,
                                        size: 28,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: EdgeInsets.all(16.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            gtx.likedList[index].placeName,
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.location_pin,
                                                size: 14,
                                                color: Colors.grey,
                                              ),
                                              Text(
                                                '${gtx.likedList[index].city}, ${gtx.likedList[index].country}',
                                                style: TextStyle(
                                                  color: Colors.grey,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    ElevatedButton(
                                      onPressed: () {
                                        Get.to(
                                          () => PlaceDetailsScreen(
                                            datas: gtx.likedList[index],
                                          ),
                                          transition: Transition.fade,
                                        );
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.blue,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                      ),
                                      child: Text(
                                        'View Details',
                                        style: TextStyle(color: Colors.white),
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
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(
            () => ExplorePlacesScreen(type: 'save'),
            transition: Transition.fade,
          );
        },
        backgroundColor: Colors.blue,
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
