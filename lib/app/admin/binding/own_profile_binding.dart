import '../../../exports.dart';

class OwnProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OwnProfileController>(
      () => OwnProfileController(),
    );
  }
}
