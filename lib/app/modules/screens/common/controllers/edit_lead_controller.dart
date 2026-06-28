import 'package:crm_project/exports.dart';

import '../../../../data/server/utilities_apis.dart';

class EditLeadController extends GetxController {
  TextEditingController nameController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController titleController = TextEditingController();
  TextEditingController notesController = TextEditingController();
  TextEditingController countryController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController industryController = TextEditingController();
  TextEditingController leadStatusController = TextEditingController();
  TextEditingController assignedToController = TextEditingController();
  TextEditingController postalCodeController = TextEditingController();
  TextEditingController customerIdCodeController = TextEditingController();
  TextEditingController leadSourceCodeController = TextEditingController();
  TextEditingController stateRegionController = TextEditingController();
  TextEditingController companyNameController = TextEditingController();
  TextEditingController emailAddressController = TextEditingController();
  TextEditingController contactPersonController = TextEditingController();
  TextEditingController lastContactedController = TextEditingController();
  TextEditingController nextFollowUpDateController = TextEditingController();
  TextEditingController opportunityStageController = TextEditingController();
  TextEditingController revenuePotentialController = TextEditingController();

  String userId = "";
  String leadId = "";
  LeadsDetailsModel? leadsDetailsModel;
  @override
  void onInit() {
    super.onInit();
    getInitData();
  }

  getInitData() {
    var controller = Get.put(CallingScreenController());
    var data = controller.leadsDetailsModel;
    leadsDetailsModel = controller.leadsDetailsModel;
    userId = controller.userData.uid!;
    leadId = controller.leadsDetailsModel.leadId!;
    nameController.text = data.name ?? "";
    ageController.text = data.age ?? "";
    cityController.text = data.city ?? "";
    titleController.text = data.title ?? "";
    notesController.text = data.notes ?? "";
    countryController.text = data.country ?? "";
    addressController.text = data.address ?? "";
    industryController.text = data.industry ?? "";
    leadStatusController.text = data.leadStatus ?? "";
    assignedToController.text = data.assignedTo ?? "";
    postalCodeController.text = data.postalCode ?? "";
    customerIdCodeController.text = data.customerId ?? "";
    leadSourceCodeController.text = data.leadSource ?? "";
    stateRegionController.text = data.stateRegion ?? "";
    companyNameController.text = data.companyName ?? "";
    emailAddressController.text = data.emailAddress ?? "";
    contactPersonController.text = data.contactPerson ?? "";
    lastContactedController.text = data.lastContacted ?? "";
    nextFollowUpDateController.text = data.nextFollowUpDate ?? "";
    opportunityStageController.text = data.opportunityStage ?? "";
    revenuePotentialController.text = data.revenuePotential ?? "";
    update();
  }

  onTapSaveData() {
    var controller = Get.put(CallingScreenController());
    if (nameController.text != "") {
      controller.leadsDetailsModel. title= titleController.text;
    controller.leadsDetailsModel.phoneNumber= leadsDetailsModel!.phoneNumber!;
    controller.leadsDetailsModel.name= nameController.text;
    controller.leadsDetailsModel.emailAddress= emailAddressController.text;
    controller.leadsDetailsModel.age=ageController.text;
    controller.leadsDetailsModel.country= countryController.text;
    controller.leadsDetailsModel.assignedTo= assignedToController.text;
    controller.leadsDetailsModel.notes= notesController.text;
    controller.leadsDetailsModel.address= addressController.text;
    controller.leadsDetailsModel.city= cityController.text;
    controller.leadsDetailsModel.companyName= companyNameController.text;
    controller.leadsDetailsModel.contactPerson= contactPersonController.text;
    controller.leadsDetailsModel.customerId= customerIdCodeController.text;
    controller.leadsDetailsModel.industry= industryController.text;
    controller.leadsDetailsModel.lastContacted= lastContactedController.text;
    controller.leadsDetailsModel.leadSource= leadSourceCodeController.text;
    controller.leadsDetailsModel.leadStatus= leadStatusController.text;
    controller.leadsDetailsModel.nextFollowUpDate= nextFollowUpDateController.text;
    controller.leadsDetailsModel.opportunityStage= opportunityStageController.text;
    controller.leadsDetailsModel.postalCode= postalCodeController.text;
    controller.leadsDetailsModel.revenuePotential= revenuePotentialController.text;
    controller.leadsDetailsModel.stateRegion= stateRegionController.text;
    controller.leadsDetailsModel.timestamp= leadsDetailsModel!.timestamp!;
    controller.leadsDetailsModel.trial= leadsDetailsModel!.trial!;
    controller.leadsDetailsModel.callMissed= leadsDetailsModel!.callMissed!;
    controller.leadsDetailsModel.talkingCalls= leadsDetailsModel!.talkingCalls!;
    controller.leadsDetailsModel.meetings= leadsDetailsModel!.meetings!;
    controller.leadsDetailsModel.totalCalls= leadsDetailsModel!.totalCalls!;
    controller.leadsDetailsModel.taskMissed= leadsDetailsModel!.taskMissed!;
    controller.update();
      editLeadData(userId, leadId, leadsDetailsModel!);
    } else {
      Message().toast("Name is compulsory", alert: true);
    }
  }
}
