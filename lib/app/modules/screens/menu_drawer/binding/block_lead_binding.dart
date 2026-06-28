import 'package:crm_project/app/modules/screens/menu_drawer/controller/block_lead_controller.dart';
import 'package:crm_project/exports.dart';

class BlockLeadBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BlockLeadController>(
      () => BlockLeadController(),
    );
  }
}
