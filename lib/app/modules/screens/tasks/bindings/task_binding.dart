import '../../../../../exports.dart';

class TaskBinding extends Bindings {
  @override
  void dependencies() {
    return Get.lazyPut(
      () => TaskController(),
    );
  }
}
