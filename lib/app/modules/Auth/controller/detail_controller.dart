import 'package:crm_project/app/data/server/push_notification_services.dart';
import 'package:crm_project/app/widgets/upload_image_dialog.dart';

import '../../../../exports.dart';
import '../../../data/server/utilities_apis.dart';
import '../../../routes/checking_routes.dart';
import '../../../widgets/image_uploading_widget.dart';

class DetailController extends GetxController {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final RxString selectedTypeValue = ''.obs;
  bool loading = false;
  bool imageLoading = false;
  String? downloadURL;

  UserDataModel? userData;
  Map? admin;

  @override
  void onInit() {
    super.onInit();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    LocalStorage storage = LocalStorage();
    userData = storage.getUserData();
    admin = storage.getAdminData() ?? {};
    selectedTypeValue.value = admin?["user_type"] ?? "";
    downloadURL = userData?.profileUrl ?? "";

    nameController.text = userData?.name ?? "";
    phoneController.text = userData?.phone ?? "";

    update();
  }
/*-------------------------------[ On Tap Buttons ]-------------------------------------------------------------------------------*/

  void onTapUploadImage() {
    Get.dialog(
        ImageUploadDialogDesign(
            galleyTap: () async {
      _setImageLoading(true);
      downloadURL = await pickImage(ImageSource.gallery);
      _setImageLoading(false);
    }, cameraTap: () async {
      _setImageLoading(true);
      downloadURL = await pickImage(ImageSource.camera);
      _setImageLoading(false);
    }));
    update();
  }

  void onTapSelectedType(String type) {
    selectedTypeValue.value = type;
    update();
  }

  Future<void> onTapSubmitButton() async {
    if (Validation().detailsScreen(
      phone: phoneController.text.trim(),
      name: nameController.text.trim(),
      type: selectedTypeValue.value,
    )) {
      _setLoading(true);
      await _updateUserDetails();
      _setLoading(false);
    } else {
      _setLoading(false);
    }
  }

/*-------------------------------------------------------[ other Utils ]-----------------------------------------------*/
  Future<void> _updateUserDetails() async {
    await updateDetailUserData(
      adminUid: admin!["admin_id"],
      name: nameController.text.trim(),
      id: userData?.uid,
      phone: phoneController.text.trim(),
      profileUrl: downloadURL,
      userType: selectedTypeValue.value,
      subLastDay: admin?["subscription_last_day"] ?? "",
      subMode: admin?["subscription_mode"] ?? false,
      subStartDay: admin?["subscription_start_day"] ?? '',
    );

    if (selectedTypeValue.value == "team_member") {
      await manageBackendAdmin(admin!, nameController.text.toString(), userData?.uid ?? "");
      Get.offAllNamed(AppRoutes.memberWelcomeScreen, arguments: admin?["admin_name"]);
    } else {
      checkingRoute(
        userType: selectedTypeValue.value,
        subscriptionMode: false,
        newUser: true,
      );
    }
  }

  // Private method to set loading state
  void _setLoading(bool value) {
    loading = value;
    update();
  }

  void _setImageLoading(bool value) {
    loading = value;
    update();
  }
}
