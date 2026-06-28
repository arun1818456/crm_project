

import 'package:crm_project/exports.dart';

class ShortByController extends GetxController{

  String  selectedFilter="";
  String  selectedType="";
  double rotationAngle = 0.0;

  changingFilterData(String value,String type){
    selectedFilter=value;
    selectedType=type;
    update();
  }
}