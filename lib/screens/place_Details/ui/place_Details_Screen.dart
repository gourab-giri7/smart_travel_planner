import 'dart:convert';
import 'dart:developer';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_travel_planner/controller/getxController.dart';
import 'package:smart_travel_planner/models/mainCardModel.dart';
import 'package:smart_travel_planner/datas/allDatas.dart';
import 'package:smart_travel_planner/screens/itinerary/functions/itineraryController.dart';
import 'package:smart_travel_planner/screens/place_Details/functions/placeDetailsController.dart';
import 'package:smart_travel_planner/screens/saved/functions/savedController.dart';
import 'package:smart_travel_planner/utils/widget/snakebar.dart';

class PlaceDetailsScreen extends StatefulWidget {
  final CardModel datas;
  const PlaceDetailsScreen({super.key, required this.datas});

  @override
  State<PlaceDetailsScreen> createState() =>
      _PlaceDetailsScreenState(datas: datas);
}

class _PlaceDetailsScreenState extends State<PlaceDetailsScreen> {
  final CardModel datas;
  _PlaceDetailsScreenState({required this.datas});
  SharedPreferences? pref;
  final gtx = Get.put(Getx());
  @override
  void initState() {
    getData();
    // TODO: implement initState
    super.initState();
  }

  void getData() async {
    pref = await SharedPreferences.getInstance();
    var liked = pref?.getString('liked');
    var itinerary = pref?.getString('itinerary');
    Itinerarycontroller.loadDatas(itinerary);
    Savedcontroller.loadDatas(liked);
    gtx.isLiked.value = PlacedetailsController.likeChecker(
      LikedDatas.liked,
      datas.placeName,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: MediaQuery.heightOf(context) / 3,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(datas.placeImage),
                fit: BoxFit.cover,
              ),
            ),
          ),

          SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: MediaQuery.heightOf(context) / 3.5,
                  child: SafeArea(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Row(
                        crossAxisAlignment: .start,
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          IconButton(
                            onPressed: () => Get.back(),
                            style: ButtonStyle(
                              backgroundColor: WidgetStatePropertyAll(
                                Colors.white,
                              ),
                            ),
                            icon: Icon(Icons.arrow_back, color: Colors.black),
                          ),
                          Row(
                            children: [
                              SizedBox(width: 12),
                              Obx(
                                () => IconButton(
                                  style: ButtonStyle(
                                    backgroundColor: WidgetStatePropertyAll(
                                      Colors.white38,
                                    ),
                                  ),
                                  onPressed: () {
                                    gtx.isLiked.value = !gtx.isLiked.value;
                                    gtx.isLiked.value
                                        ? Savedcontroller.storeCard(datas)
                                        : Savedcontroller.deleteCard(datas);

                                    pref?.setString(
                                      'liked',
                                      jsonEncode(LikedDatas.liked),
                                    );
                                  },
                                  icon: gtx.isLiked.value
                                      ? Icon(
                                          Icons.favorite_outlined,
                                          color: Colors.red,
                                          size: 28,
                                        )
                                      : Icon(
                                          Icons.favorite_border,
                                          color: Colors.black,
                                          size: 28,
                                        ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(32),
                    ),
                  ),
                  child: Column(
                    spacing: 8,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        datas.placeName,
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: [
                          Icon(Icons.location_on, size: 16, color: Colors.grey),
                          Text(
                            '${datas.city}, ${datas.country}',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                      Row(
                        spacing: 10,
                        children: [
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.blue.withOpacity(0.05),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                spacing: 8,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    spacing: 5,
                                    children: [
                                      Icon(
                                        Icons.wb_sunny_outlined,
                                        size: 16,
                                        color: Colors.blue,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      Text(
                                        'WEATHER',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.blue,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    '${datas.temperature}°C, ${datas.weatherType}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.blue.withOpacity(0.05),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                spacing: 8,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    spacing: 5,
                                    children: [
                                      Icon(
                                        Icons.star_border,
                                        size: 16,
                                        color: Colors.blue,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      Text(
                                        'RATING',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.blue,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    '4.9 (2.4k)',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      Text(
                        'About this destination',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(datas.desc, style: TextStyle(color: Colors.black45)),

                      Text(
                        'Location',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        height: 180,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: CachedNetworkImage(
                          fit: BoxFit.cover,
                          imageUrl:
                              'https://media.wired.com/photos/59269cd37034dc5f91bec0f1/191:100/w_1280,c_limit/GoogleMapTA.jpg',
                          placeholder: (context, url) {
                            return Center(
                              child: CircularProgressIndicator(
                                color: Colors.black,
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(height: 100),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: SizedBox(
                width: MediaQuery.widthOf(context),
                child: ElevatedButton(
                  onPressed: () async {
                    DateTime? selectedDate = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2200),
                      builder: (context, child) {
                        return Theme(
                          data: Theme.of(context).copyWith(
                            colorScheme: const ColorScheme.light(
                              primary: Colors.blue,
                              onPrimary: Colors.white,
                              onSurface: Colors.black,
                            ),
                            dialogBackgroundColor: Colors.white,
                          ),
                          child: child!,
                        );
                      },
                    );
                    if (selectedDate != null) {
                      CardModel nData = CardModel(
                        placeName: datas.placeName,
                        city: datas.city,
                        country: datas.country,
                        temperature: datas.temperature,
                        weatherType: datas.weatherType,
                        placeImage: datas.placeImage,
                        desc: datas.desc,
                        date: selectedDate.toIso8601String(),
                      );

                      await Itinerarycontroller.storeCard(nData).whenComplete(
                        () => pref?.setString(
                          'itinerary',
                          jsonEncode(
                            ItinerayDatas.datas.map((e) => e.toJson()).toList(),
                          ),
                        ),
                      );
                      showCustomSnackbar(
                        title: 'Done',
                        subtitle: 'Trip added to itinerary list',
                        backgroundColor: Colors.green,
                        icon: Icons.done,
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: Text(
                    'Add to Itinerary',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
