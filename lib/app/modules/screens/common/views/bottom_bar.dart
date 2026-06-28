import '../../../../../exports.dart';

class BottomBar extends StatefulWidget {
  const BottomBar({super.key});
  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  final controller = Get.put(BottomController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BottomController>(
        init: BottomController(),
        builder: (controller) {
          return PlainValidate(
            userType: /*Get.arguments["user_type"]??*/"",
            planExpire:/* Get.arguments["expire"]*/false,
            child: Scaffold(
                body: Center(
                  child: controller.pages[controller.selectedIndex].view,
                ),
                bottomNavigationBar: _bottomNavigation()),
          );
        });
  }

  _bottomNavigation() => BottomNavigationBar(
      backgroundColor: AppColors.fadeColor,
      items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(
            icon: ImageIcon(
              AssetImage(leadsIcon),
              size: 22,
            ),
            label: "Leads"),
        BottomNavigationBarItem(
          icon: ImageIcon(
            AssetImage(taskIcon),
            size: 22,
          ),
          label: "Today's Task",
        ),
        BottomNavigationBarItem(
          icon: ImageIcon(
            AssetImage(prioritizerIcon),
            size: 22,
          ),
          label: "prioritizer",
        ),
        BottomNavigationBarItem(
          icon: ImageIcon(
            AssetImage(reportIcon),
            size: 22,
          ),
          label: "reports",
        ),
      ],
      type: BottomNavigationBarType.fixed,
      currentIndex: controller.selectedIndex,
      unselectedFontSize: 13,
      selectedFontSize: 13,
      iconSize: 30,

      fixedColor: AppColors.blackColor,
      unselectedItemColor: AppColors.greyColor,
      unselectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w600, color: Colors.black, fontSize: 12),
      selectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.w600,
        // color: AppColors.blueColor,
        fontSize: 12,
      ),
      onTap: controller.onItemTapped,
      elevation: 0);
}
