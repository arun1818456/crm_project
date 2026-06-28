import '../../../../../exports.dart';

class BottomController extends GetxController {
  var selectedIndex = 0;

  List<NavigationItem> pages = <NavigationItem>[
    NavigationItem(title: "leads", view: const HomeScreen()),
    NavigationItem(title: "task", view: const TaskScreen()),
    NavigationItem(title: "prioritize", view: const PrioritizerScreen()),
    NavigationItem(title: "data\nInsights", view: const ReportScreen()),
  ];

  /// On Tap Buttons

  onItemTapped(int index) async {
    final controller = Get.put(HomeController());
    selectedIndex = index;
    update();
    if (index == 0) {
      controller.onInit();
    }
  }

  onTapBack() {
    selectedIndex = 0;
    update();
  }
}
