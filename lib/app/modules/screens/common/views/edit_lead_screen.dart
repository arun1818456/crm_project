import 'package:crm_project/app/modules/screens/common/controllers/edit_lead_controller.dart';

import '../../../../../exports.dart';

class EditLeadScreen extends StatefulWidget {
  const EditLeadScreen({super.key});

  @override
  State<EditLeadScreen> createState() => _EditLeadScreenState();
}

class _EditLeadScreenState extends State<EditLeadScreen> {

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: EditLeadController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            leading: const CustomCircularButton(),
            centerTitle: true,
            title: Text(
              "Edit Lead",
              style: w_700.copyWith(color: AppColors.blueColor, fontSize: 25),
            ),
            actions: [
              TextButton(
                  onPressed: () {
                  controller.onTapSaveData();
                  Get.back();
                  },
                  child: Text(
                    "Save",
                    style: w_600.copyWith(color: AppColors.blueColor),
                  )),
              gap(width: 10)
            ],
          ),
          body: body(controller),
        );
      },
    );
  }

  Widget body(EditLeadController controller) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          MyTextFieldForm(
            tfController: controller.nameController,
            headerText: "Name",
            hintText: "Enter Name",
            bottomPadding: 15,
          ),
          MyTextFieldForm(
            tfController: controller.addressController,
            headerText: "Address",
            hintText: "Enter Address",
            bottomPadding: 15,
          ),
          MyTextFieldForm(
            tfController: controller.ageController,
            headerText: "Age",
            hintText: "Enter Age",
            bottomPadding: 15,
          ),
          MyTextFieldForm(
            tfController: controller.cityController,
            headerText: "City",
            hintText: "Enter City",
            bottomPadding: 15,
          ),
          MyTextFieldForm(
            tfController: controller.companyNameController,
            headerText: "Company",
            hintText: "Enter Company",
            bottomPadding: 15,
          ),
          MyTextFieldForm(
            tfController: controller.countryController,
            headerText: "Country",
            hintText: "Enter Country",
            bottomPadding: 15,
          ),
          MyTextFieldForm(
            tfController: controller.emailAddressController,
            headerText: "Email",
            hintText: "Enter Email",
            bottomPadding: 15,
          ),
          MyTextFieldForm(
            tfController: controller.postalCodeController,
            headerText: "Postal Code",
            hintText: "Enter Postel Code",
            bottomPadding: 15,
          ),
          MyTextFieldForm(
            tfController: controller.industryController,
            headerText: "Industry",
            hintText: "Enter Industry",
            bottomPadding: 15,
          ),
          MyTextFieldForm(
            tfController: controller.stateRegionController,
            headerText: "State Region",
            hintText: "Enter State Region",
            bottomPadding: 15,
          ),
          MyTextFieldForm(
            tfController: controller.titleController,
            headerText: "Title",
            hintText: "Enter Title",
            bottomPadding: 15,
          ),
          MyTextFieldForm(
            tfController: controller.notesController,
            headerText: "Notes",
            hintText: "Enter Notes",
            bottomPadding: 15,
          ),
          MyTextFieldForm(
            tfController: controller.leadSourceCodeController,
            headerText: "Leads Source",
            hintText: "Enter Leads Source",
            bottomPadding: 15,
          ),
          MyTextFieldForm(
            tfController: controller.revenuePotentialController,
            headerText: "Revenue Potential",
            hintText: "Enter Revenue Potential",
            bottomPadding: 15,
          ),
          MyTextFieldForm(
            tfController: controller.opportunityStageController,
            headerText: "Opportunity Stage",
            hintText: "Enter Opportunity Stage",
            bottomPadding: 15,
          ),
          MyTextFieldForm(
            tfController: controller.nextFollowUpDateController,
            headerText: "Next FollowUp",
            hintText: "Enter Next FollowUp",
            bottomPadding: 15,
          ),
          MyTextFieldForm(
            tfController: controller.leadStatusController,
            headerText: "Lead Status",
            hintText: "Enter Lead Status",
            bottomPadding: 15,
          ),
          MyTextFieldForm(
            tfController: controller.assignedToController,
            headerText: "Assigned To",
            hintText: "Enter Assigned to",
            bottomPadding: 15,
          ),
          MyTextFieldForm(
            tfController: controller.contactPersonController,
            headerText: "Contact Person",
            hintText: "Enter Contact Person",
            bottomPadding: 15,
          ),
          MyTextFieldForm(
            tfController: controller.customerIdCodeController,
            headerText: "Customer Id Code",
            hintText: "Enter Customer Id Code",
            bottomPadding: 15,
          ),
          MyTextFieldForm(
            tfController: controller.lastContactedController,
            hintText: "Enter Last Contact",
            headerText: "Last Contact",
            bottomPadding: 15,
          ),
        ],
      ),
    );
  }
}
