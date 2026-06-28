import 'package:crm_project/app/modules/screens/common/controllers/staging_controller.dart';
import 'package:crm_project/exports.dart';

class StagingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StagingController>(
      () => StagingController(),
    );
  }
}
