import 'package:crm_project/app/modules/screens/common/controllers/add_call_data_controller.dart';
import 'package:crm_project/exports.dart';

class AddCallDataBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddCallDataController>(
      () => AddCallDataController(),
    );
  }
}
