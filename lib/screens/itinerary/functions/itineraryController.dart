import 'dart:convert';
import 'dart:developer';

import 'package:smart_travel_planner/datas/allDatas.dart';
import 'package:smart_travel_planner/models/mainCardModel.dart';

class Itinerarycontroller {
  static Future<List<CardModel>> loadDatas(dynamic data) async {
    if (data != null) {
      final List decoded = await jsonDecode(data);
      return ItinerayDatas.datas = decoded
          .map((e) => CardModel.fromJson(e))
          .toList();
    } else {
      return ItinerayDatas.datas = [];
    }
  }

  static Future<void> storeCard(CardModel data) async {
    // log(data.date);
    bool isNotPresent = true;
    for (int i = 0; i < ItinerayDatas.datas.length; i++) {
      if (ItinerayDatas.datas[i].placeName == data.placeName) {
        isNotPresent = false;
        break;
      }
    }
    if (isNotPresent) {
      log(name: 'jsgd', data.date);
      ItinerayDatas.datas.add(data);
    }
  }

  static Future<void> deleteCard(CardModel data) async {
    ItinerayDatas.datas.removeWhere(
      (element) => element.placeImage == data.placeName,
    );
  }
}
