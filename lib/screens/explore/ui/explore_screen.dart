import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/route_manager.dart';
import 'package:smart_travel_planner/api/fatch_api.dart';
import 'package:smart_travel_planner/controller/getxController.dart';
import 'package:smart_travel_planner/datas/allDatas.dart';
import 'package:smart_travel_planner/screens/place_Details/ui/place_Details_Screen.dart';

class ExplorePlacesScreen extends StatefulWidget {
  final String type;
  const ExplorePlacesScreen({super.key, required this.type});

  @override
  State<ExplorePlacesScreen> createState() =>
      _ExplorePlacesScreenState(type: type);
}

class _ExplorePlacesScreenState extends State<ExplorePlacesScreen> {
  String type;
  _ExplorePlacesScreenState({required this.type});
  final categories = ['All', 'Kolkata', 'Bangalore', 'Delhi'];

  final gtx = Get.put(Getx());
  @override
  void initState() {
    if (type != 'Home' && type != 'save' && type != 'Default') {
      getData(type);
      gtx.isLoadExplore.value = true;
    } else {
      ExploreDatas.explore = HomeData.homeData;
    }
    // TODO: implement initState
    super.initState();
  }

  void getData(String city) async {
    ExploreDatas.explore = await getplace(city, '5');
    gtx.selectList.value = [true, false, false, false];
    gtx.isLoadExplore.value = false;
    log(ExploreDatas.explore.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Explore Places',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: Obx(
        () => Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                spacing: 10,
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: TextFormField(
                        autofocus: type == 'Home',
                        onChanged: (value) {
                          gtx.isLoadExplore.value = true;
                          value.isEmpty
                              ? getData('london')
                              : getData(value.trim());
                        },
                        onTapUpOutside: (event) =>
                            FocusManager.instance.primaryFocus!.unfocus(),
                        cursorColor: Colors.black,
                        decoration: InputDecoration(
                          hintText: 'Search by city name ',
                          hintStyle: TextStyle(color: Colors.black54),
                          prefixIcon: Icon(Icons.search, color: Colors.black54),
                          fillColor: Colors.white,
                          filled: true,
                          border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.blue),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 70,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        gtx.selectList.value = [false, false, false, false];
                        gtx.selectList[index] = true;
                        gtx.isLoadExplore.value = true;
                        categories[index] == 'All'
                            ? getData('london')
                            : getData(categories[index]);
                      },
                      child: Container(
                        margin: EdgeInsets.only(right: 10),
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: gtx.selectList[index]
                              ? Colors.blue
                              : Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: Text(
                          categories[index],
                          style: TextStyle(
                            color: gtx.selectList[index]
                                ? Colors.white
                                : Colors.black54,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              gtx.isLoadExplore.value
                  ? Expanded(
                      child: Center(
                        child: CircularProgressIndicator(color: Colors.black),
                      ),
                    )
                  : ExploreDatas.explore.isEmpty
                  ? Expanded(
                      child: Center(
                        child: Image.asset('assets/no-data.png', scale: 5),
                      ),
                    )
                  : Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.all(16),
                        itemCount: ExploreDatas.explore.length,
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () => Get.to(
                              () => PlaceDetailsScreen(
                                datas: ExploreDatas.explore[index],
                              ),
                            ),
                            child: Container(
                              margin: EdgeInsets.only(bottom: 20),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.03),
                                    blurRadius: 10,
                                    offset: Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  Stack(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.vertical(
                                          top: Radius.circular(20),
                                        ),
                                        child: Image.network(
                                          ExploreDatas
                                              .explore[index]
                                              .placeImage,
                                          height: 200,
                                          width: double.infinity,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      Positioned(
                                        top: 15,
                                        left: 15,
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.white.withOpacity(
                                              0.9,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: Row(
                                            children: [
                                              Icon(
                                                Icons.star,
                                                size: 14,
                                                color: Colors.orange,
                                              ),
                                              Text(
                                                '4.$index',
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Padding(
                                    padding: EdgeInsets.all(16),
                                    child: Column(
                                      spacing: 10,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            ExploreDatas
                                                .explore[index]
                                                .placeName,
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        Text(
                                          ExploreDatas.explore[index].desc,
                                          style: TextStyle(
                                            color: Colors.black38,
                                            fontSize: 13,
                                            height: 1.4,
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            Icon(
                                              Icons.location_on_outlined,
                                              size: 15,
                                              color: Colors.black54,
                                              fontWeight: FontWeight.bold,
                                            ),
                                            Text(
                                              ' ${ExploreDatas.explore[index].city}, ${ExploreDatas.explore[index].country}',
                                              style: TextStyle(
                                                color: Colors.black54,
                                                fontSize: 15,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
