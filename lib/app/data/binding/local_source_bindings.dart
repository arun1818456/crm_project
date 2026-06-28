import '../../../exports.dart';

class LocalSourceBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LocalStorage>(
      () => LocalStorage(),
      fenix: true,
    );
  }
}
