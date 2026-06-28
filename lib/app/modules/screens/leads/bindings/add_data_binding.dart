import '../../../../../exports.dart';

class AddLeadDataBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddLeadDataController>(
      () => AddLeadDataController(),
    );
  }
}
