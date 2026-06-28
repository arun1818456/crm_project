import 'exports.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        keyBoardOff();
      },
      child: GetMaterialApp(
        // home: SuccessFullPage(),
        theme: ThemeData(
            scaffoldBackgroundColor: AppColors.whiteColor,
            appBarTheme:
                const AppBarTheme(backgroundColor: AppColors.whiteColor)),
        initialRoute: AppPages.init,
        initialBinding: InitialBinding(),
        getPages: AppPages.routes,
        debugShowCheckedModeBanner: false,
        enableLog: true,
      ),
    );
  }
}

keyBoardOff() {
  FocusScopeNode currentFocus = FocusScope.of(Get.context!);
  if (!currentFocus.hasPrimaryFocus && currentFocus.focusedChild != null) {
    FocusManager.instance.primaryFocus!.unfocus();
  }
}

gap({double? height, double? width}) {
  return SizedBox(
    height: height ?? 0,
    width: width ?? 0,
  );
}
