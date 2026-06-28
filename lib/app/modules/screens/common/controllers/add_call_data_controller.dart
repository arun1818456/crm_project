

import 'package:crm_project/exports.dart';

class AddCallDataController extends GetxController{
 String selectedValue="";

  onTapSelectedValue(value){
    selectedValue=value;
    update();
  }
}