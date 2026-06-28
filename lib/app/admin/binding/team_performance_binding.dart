import '../../../exports.dart';

class TeamPerformanceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TeamPerformanceController>(
      () => TeamPerformanceController(),
    );
  }
}
