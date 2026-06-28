import '../../../../../exports.dart';

class CallingScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CallingScreenController>(
      () => CallingScreenController(),
    );
  }
}
