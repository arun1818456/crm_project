import '../../../../../exports.dart';

class PrioritizerBinding extends Bindings {
  @override
  void dependencies() {
    return Get.lazyPut(
      () => PrioritizerBinding(),
    );
  }
}
