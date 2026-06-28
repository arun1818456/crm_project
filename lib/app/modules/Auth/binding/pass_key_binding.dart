import '../../../../exports.dart';

class PassKeyBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PassKeyController>(
      () => PassKeyController(),
    );
  }
}
