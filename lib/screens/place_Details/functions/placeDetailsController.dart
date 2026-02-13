import 'package:smart_travel_planner/models/mainCardModel.dart';

class PlacedetailsController {
  static bool likeChecker(List<CardModel> datas, String text) {
    for (int i = 0; i < datas.length; i++) {
      if (datas[i].placeName == text) {
        return true;
      }
    }
    return false;
  }
}
