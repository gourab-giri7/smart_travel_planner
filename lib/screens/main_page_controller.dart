import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';
import 'package:smart_travel_planner/screens/explore/ui/explore_screen.dart';
import 'package:smart_travel_planner/screens/home/ui/home_Screen.dart';
import 'package:smart_travel_planner/screens/itinerary/ui/itineary_screen.dart';
import 'package:smart_travel_planner/screens/saved/ui/saved_Places.dart';

class MainPageController extends StatefulWidget {
  const MainPageController({super.key});

  @override
  State<MainPageController> createState() => _MainPageControllerState();
}

class _MainPageControllerState extends State<MainPageController> {
  List<Widget> pages = [
    HomeScreen(),
    ExplorePlacesScreen(type: 'Default'),
    ItineraryScreen(),
    SavedPlaces(),
  ];
  var _currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_currentIndex],
      persistentFooterDecoration: BoxDecoration(),
      bottomNavigationBar: SalomonBottomBar(
        backgroundColor: Colors.white,
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: [
          SalomonBottomBarItem(
            icon: Icon(Icons.home),
            title: Text("Home"),
            selectedColor: Colors.blue,
          ),

          SalomonBottomBarItem(
            icon: Icon(Icons.explore),
            title: Text("Explore"),
            selectedColor: Colors.blue,
          ),

          SalomonBottomBarItem(
            icon: Icon(Icons.calendar_month),
            title: Text("Itinerary"),
            selectedColor: Colors.blue,
          ),

          SalomonBottomBarItem(
            icon: Icon(Icons.favorite),
            title: Text("Saved"),
            selectedColor: Colors.blue,
          ),
        ],
      ),
    );
  }
}
