import 'dart:convert';
import 'dart:developer';
import 'package:geocoding/geocoding.dart';
import 'package:http/http.dart' as http;
import 'package:smart_travel_planner/models/mainCardModel.dart';

Future<List<CardModel>> getplace(String city, String count) async {
  List<CardModel> finalList = [];
  try {
    List<Location> locations = await locationFromAddress(city);
    var res = await http.get(
      Uri.parse(
        'https://api.geoapify.com/v2/places?categories=tourism.sights&filter=circle:${locations[0].longitude},${locations[0].latitude},6000&limit=$count&apiKey=d1bb842e197747549723151b295b9ff7',
      ),
    );
    var data = jsonDecode(res.body);
    if (data != null) {
      for (int i = 0; i < int.parse(count); i++) {
        String placeName = data['features'][i]['properties']['name'];
        String city = data['features'][i]['properties']['city'];
        String country = data['features'][i]['properties']['country'];
        Map weather = await getWeather(city);
        String temperature = weather['temp'].toString();
        String weatherType = weather['type'];
        Map imageData = await getimage(city, placeName);
        String placeImage = imageData['image'];
        String desc = imageData['desc'];
        CardModel obj = CardModel(
          placeName: placeName,
          city: city,
          country: country,
          temperature: temperature,
          weatherType: weatherType,
          placeImage: placeImage,
          desc: desc,
        );
        finalList.add(obj);
      }
      return finalList;
    }
  } catch (e) {
    log(name: 'getplace', e.toString());
  }
  return finalList;
}

Future<Map> getimage(String city, String place) async {
  try {
    var res = await http.get(
      Uri.parse(
        "https://api.unsplash.com/search/photos?query=${place}&client_id=1EcotNoo_EQpe1n-vL9ryTHgFnpKn2RRAnw-_zugDGo",
      ),
    );
    var data = jsonDecode(res.body);
    return {
      "image": data['results'][0]['urls']['small'],
      "desc":
          "${data['results'][0]['description'] ?? ""}\n${data['results'][0]['alt_description']}. Explore this beautiful destination and experience its unique charm, rich culture, and breathtaking surroundings. A perfect place to relax, discover, and create lasting memories.",
    };
  } catch (e) {
    log(name: 'getimage', e.toString());
  }
  return {
    "image":
        'https://hesolutions.com.pk/wp-content/uploads/2019/01/picture-not-available.jpg',
    "desc":
        "Explore this beautiful destination and experience its unique charm, rich culture, and breathtaking surroundings. A perfect place to relax, discover, and create lasting memories.",
  };
}

Future<Map> getWeather(String city) async {
  try {
    var res = await http.get(
      Uri.parse(
        'https://api.openweathermap.org/data/2.5/forecast?q=${city}&appid=270d33e668d1909bd8c3757f89eae045&units=metric',
      ),
    );
    var data = jsonDecode(res.body);
    // log(data.toString());
    return {
      "temp": data['list'][0]['main']['temp'],
      'type': data['list'][0]['weather'][0]['main'],
    };
  } catch (e) {
    log(name: 'getWeather', e.toString());
  }
  return {};
}

