import 'package:crm_project/app/modules/screens/common/controllers/call_response_controller.dart';
import 'package:crm_project/exports.dart';

class CallResponseBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CallResponseController>(
      () => CallResponseController(),
    );
  }
}
