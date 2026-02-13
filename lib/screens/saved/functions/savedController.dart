import 'dart:convert';

import 'package:smart_travel_planner/datas/allDatas.dart';
import 'package:smart_travel_planner/models/mainCardModel.dart';

class Savedcontroller {
    static Future<List<CardModel>> loadDatas(dynamic data) async {
   if (data != null) {
      final List decoded = await jsonDecode(data);
     return LikedDatas.liked = decoded.map((e) => CardModel.fromJson(e)).toList();
    } else {
     return LikedDatas.liked = [];
    }
  }
    static void storeCard(CardModel data) {
    LikedDatas.liked.add(data);
  }

  static Future<void> deleteCard(CardModel data) async {
    LikedDatas.liked.removeWhere(
      (element) => element.placeImage == data.placeName,
    );
  }
}
