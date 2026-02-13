import 'package:flutter/material.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';
import 'package:get/route_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_travel_planner/datas/allDatas.dart';
import 'package:smart_travel_planner/screens/explore/ui/explore_screen.dart';
import 'package:smart_travel_planner/screens/place_Details/ui/place_Details_Screen.dart';
import 'package:smart_travel_planner/utils/widget/logOutDialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  SharedPreferences? pref;
  List<String> images = [
    'assets/new york.jpg',
    'assets/dubai.jpg',
    'assets/tokyo.jpg',
  ];
  List<String> names = ['New york', 'Dubai', 'Tokyo'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: CircleAvatar(
            backgroundColor: Colors.black12,
            radius: 5,
            backgroundImage: AssetImage(
              UserData.user?.pic ?? 'assets/profile.jpeg',
            ),
          ),
        ),
        titleSpacing: 8,
        title: InkWell(
          onTap: () {
            LogOutDialog(context);
          },
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                'Welcome',
                style: TextStyle(color: Colors.black38, fontSize: 12),
              ),
              Text(
                UserData.user?.name ?? "",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Column(
            spacing: 5,
            crossAxisAlignment: .start,
            children: [
              Text(
                'Where to next, ${UserData.user?.name ?? ""}!',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                ),
              ),
              SizedBox(
                height: 50,
                child: InkWell(
                  onTap: () => Get.to(() => ExplorePlacesScreen(type: 'Home')),
                  child: TextFormField(
                    enabled: false,
                    cursorColor: Colors.black,
                    decoration: InputDecoration(
                      hintText: 'Search destinations, hotels',
                      hintStyle: TextStyle(color: Colors.black54),
                      prefixIcon: Icon(Icons.search, color: Colors.black54),
                      fillColor: Colors.white,
                      filled: true,
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ),
              ),

              Text(
                'Featured Destinations',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              HomeData.homeData.isEmpty
                  ? Expanded(
                      child: Center(
                        child: Image.asset('assets/no-data.png', scale: 5),
                      ),
                    )
                  : SizedBox(
                      height: MediaQuery.heightOf(context) / 2,
                      child: FlutterCarousel(
                        options: FlutterCarouselOptions(
                          autoPlay: true,
                          enableInfiniteScroll: true,
                          // autoPlayInterval: Duration(seconds: 2),
                        ),
                        items: [0, 1, 2].map((i) {
                          return Builder(
                            builder: (BuildContext context) {
                              return cards(i, context);
                            },
                          );
                        }).toList(),
                      ),
                    ),
              Text(
                'Foreign destination',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              SizedBox(
                height: 160 * 3,
                child: ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: HomeData.homeData.length,
                  itemBuilder: (context, index) {
                    return bottomCards(context, names[index], images[index]);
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

Widget cards(int index, context) {
  return InkWell(
    onTap: () => Get.to(
      () => PlaceDetailsScreen(datas: HomeData.homeData[index]),
      transition: Transition.fade,
    ),
    child: Container(
      margin: EdgeInsets.only(right: 10),
      height: 150,
      width: MediaQuery.widthOf(context) - 100,
      decoration: BoxDecoration(
        color: Colors.black12,
        image: DecorationImage(
          image: NetworkImage(HomeData.homeData[index].placeImage),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        children: [
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color.fromARGB(49, 0, 0, 0),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              spacing: 8,
              crossAxisAlignment: .start,
              mainAxisAlignment: .end,
              children: [
                Text(
                  HomeData.homeData[index].city,
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
                Text(
                  HomeData.homeData[index].placeName,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.location_on_outlined,
                          color: Colors.white,
                          size: 18,
                        ),
                        Text(
                          HomeData.homeData[index].country,
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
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
}

Widget bottomCards(context, String name, String image) {
  return InkWell(
    onTap: () => Get.to(() => ExplorePlacesScreen(type: name)),
    child: Container(
      margin: EdgeInsets.only(bottom: 10),
      height: 150,
      decoration: BoxDecoration(
        color: Colors.black12,
        image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color.fromARGB(49, 0, 0, 0),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Align(
          alignment: Alignment.bottomLeft,
          child: Text(
            name,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 25,
            ),
          ),
        ),
      ),
    ),
  );
}
