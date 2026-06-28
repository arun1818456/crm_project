import '../../../../exports.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  final DetailController controller = Get.put(DetailController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        return LoadingPage(
          loading: controller.loading,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                gap(height: 50),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  width: Get.width,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: AppColors.fadeColor,
                  ),
                  child: Column(
                    children: [
                      gap(height: 15),
                      _buildProfileImage(),
                      MyTextFieldForm(
                        tfController: controller.nameController,
                        hintText: "Name",
                        topPadding: 16,
                        horizontalPadding: 16,
                        kImage: Icons.person,
                      ),
                      MyTextFieldForm(
                        keyboardType: TextInputType.phone,
                        tfController: controller.phoneController,
                        hintText: "Phone Number",
                        topPadding: 16,
                        bottomPadding: 25,
                        horizontalPadding: 16,
                        kImage: Icons.phone_android,
                      ),
                    ],
                  ),
                ),
                if (controller.selectedTypeValue.value != "team_member")
                  _buildUserTypeSelection(),
                _buildSubmitButton(),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildProfileImage() {
    return GestureDetector(
      onTap: controller.onTapUploadImage,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(100),
        child: Container(
          height: Get.width / 3,
          width: Get.width / 3,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: AppColors.fadeColor,
            image: const DecorationImage(
              image: AssetImage(personBg),
            ),
          ),
          child: controller.imageLoading
              ? const CircularProgressIndicator()
              : (controller.downloadURL != null && controller.downloadURL != "")
              ? NetworkImageWidget(imageUrl: controller.downloadURL ?? "")
              : Center(
            child: Text(
              "Add +",
              style: w_400.copyWith(fontSize: 20),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildUserTypeSelection() {
    return Container(
      padding: const EdgeInsets.all(17),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      width: Get.width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.fadeColor,
      ),
      child: Column(
        children: [
          Text(
            "Who will use this CRM in the sale process?",
            style: w_700.copyWith(color: AppColors.blueColor),
          ),
          _buildUserTypeOptions(),
          _buildUserTypeInfo(),
        ],
      ),
    );
  }

  Widget _buildUserTypeOptions() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.fadeColor),
      ),
      child: Obx(() {
        return Column(
          children: [
            _buildUserTypeOption("my_self", "₹ I am buying for myself"),
            Divider(color: AppColors.greyColor, height: 0),
            _buildUserTypeOption("team_admin", "₹ I am buying for my team"),
          ],
        );
      }),
    );
  }

  Widget _buildUserTypeOption(String type, String text) {
    return GestureDetector(
      onTap: () => controller.onTapSelectedType(type),
      child: Container(
        height: 50,
        width: Get.width,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
          color: controller.selectedTypeValue.value == type
              ? AppColors.blueColor
              : Colors.transparent,
        ),
        child: Center(
          child: Text(
            text,
            style: w_500.copyWith(
              fontSize: 18,
              color: controller.selectedTypeValue.value == type
                  ? AppColors.whiteColor
                  : AppColors.blackColor,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildUserTypeInfo() {
    return RichText(
      text: TextSpan(
        text: "Difference between buying for myself & my team?",
        style: w_500.copyWith(fontSize: 16),
        children: [
          TextSpan(
            text: " Watch a 30-sec video",
            style: const TextStyle(
              color: AppColors.blueColor,
              fontWeight: FontWeight.bold,
              height: 1.5,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                // Navigate to video or do something
              },
          ),
        ],
      ),
    );
  }

  Widget _buildSubmitButton() {
    return CustomButton(
      topPadding: controller.selectedTypeValue.value == "team_member" ? 40 : 0,
      leftPadding: 16,
      rightPadding: 16,
      width: controller.selectedTypeValue.value == "team_member"
          ? Get.width
          : Get.width / 3 + 40,
      buttonHeight: 40,
      onPressed: controller.onTapSubmitButton,
      text: "Submit",
      color: AppColors.blueColor,
      textColor: AppColors.whiteColor,
      bottomPadding: 80,
    );
  }
}
