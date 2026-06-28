import '../../../../../exports.dart';

class UniqueBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UniqueViewController>(
      () => UniqueViewController(),
    );
  }
}
