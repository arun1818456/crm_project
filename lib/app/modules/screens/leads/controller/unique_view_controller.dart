import '../../../../../exports.dart';

class UniqueViewController extends GetxController {
  List<String> listData = ["Name", "Number", "Location", "repeat"];
  RxString currentSelected = "Name".obs;
  String searchQuery = '';
  //on Tap
  onItemTapped(String value) async {
    currentSelected.value = value;
    update();
  }


}
