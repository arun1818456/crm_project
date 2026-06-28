import '../../../../../exports.dart';

class BottomBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BottomController>(
      () => BottomController(),
    );
  }
}
