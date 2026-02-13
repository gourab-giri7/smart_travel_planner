import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:smart_travel_planner/datas/allDatas.dart';
import 'package:smart_travel_planner/models/mainCardModel.dart';

class Getx extends GetxController {
  RxBool isLogin = false.obs;
  // for explore places page
  RxBool isLoadExplore = false.obs;
  RxList<bool> selectList = [true,false,false,false].obs;
  RxList<CardModel> exploreList = <CardModel>[].obs;
  // for place details page
  RxBool isLiked = false.obs;
  // for saved page
  RxBool isEmptyList = true.obs;
  RxList<CardModel> likedList = <CardModel>[].obs;
  // for itineray page
  RxList<CardModel> itinerayList = <CardModel>[].obs;
}
