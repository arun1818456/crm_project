import '../../../../exports.dart';

class TeamSubscriptionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TeamSubscriptionController>(
      () => TeamSubscriptionController(),
    );
  }
}
