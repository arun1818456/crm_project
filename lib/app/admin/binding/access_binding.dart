import '../../../exports.dart';

class AccessBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AccessController>(
      () => AccessController(),
    );
  }
}
