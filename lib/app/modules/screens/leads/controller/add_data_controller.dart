import 'package:excel/excel.dart';
import 'package:csv/csv.dart';
import 'package:firebase_database/firebase_database.dart';
import '../../../../../exports.dart';

class AddLeadDataController extends GetxController {
  List<TextEditingController> textControllers = [];
  DatabaseReference dbRef = FirebaseDatabase.instance.ref();
  bool loading = false;
  List<List<String>> columns = [];
  var selectedItem = 'Name';
  bool addManuallyValue = false;
  List selectedTitleData = [
    {"key": null, "value": null},
    {"key": null, "value": null}
  ];

  Map<String, dynamic> sendingData = {
    "name": "",
    "age": "",
    "customer_id": "",
    "company_name": "",
    "contact_person": "",
    "email_address": "",
    "phone_number": "",
    "city": "",
    "lead_status": "",
    "assigned_to": "",
    "next_follow_up_date": "",
    "opportunity_stage": "",
    "title": "",
    "address": "",
    "state_region": "",
    "postal_code": "",
    "country": "",
    "lead_source": "",
    "industry": "",
    "last_contacted": "",
    "notes": "",
    "revenue_potential": "",
    "time_stamp": DateTime.now().toString(),
    "total_calls": 0,
    "talking_calls": 0,
    "call_missed": 0,
    "task_missed": 0,
    "meetings": 0,
    "trial": false,
    "is_lead_closed":false
  };


  @override
  void onInit() {
    super.onInit();
    // Initialize TextEditingControllers based on manualTxtData length
    textControllers = List.generate(
      2,
      (index) => TextEditingController(),
    );
  }

  @override
  void onClose() {
    // Dispose all controllers when not needed
    for (var controller in textControllers) {
      controller.dispose();
    }
    super.onClose();
  }

  /// dropdown Data

  var items = [
    {"key": "name", "value": "Name"},
    {"key": "age", "value": "Age"},
    {"key": "customer_id", "value": "Customer ID"},
    {"key": "company_name", "value": "Company Name"},
    {"key": "contact_person", "value": "Contact Person"},
    {"key": "email_address", "value": "Email Address"},
    {"key": "phone_number", "value": "Phone Number"},
    {"key": "city", "value": "City"},
    {"key": "lead_status", "value": "Lead Status"},
    {"key": "assigned_to", "value": "Assigned To"},
    {"key": "next_follow_up_date", "value": "Next Follow-Up Date"},
    {"key": "opportunity_stage", "value": "Opportunity Stage"},
    {"key": "title", "value": "Title"},
    {"key": "address", "value": "Address"},
    {"key": "state_region", "value": "State/Region"},
    {"key": "postal_code", "value": "Postal Code"},
    {"key": "country", "value": "Country"},
    {"key": "lead_source", "value": "Lead Source"},
    {"key": "industry", "value": "Industry"},
    {"key": "last_contacted", "value": "Last Contacted"},
    {"key": "notes", "value": "Notes"},
    {"key": "revenue_potential", "value": "Revenue Potential"},
  ];

  /// file pick

  pickAndReadExcelFile1() async {
    FilePickerResult? result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['csv', 'xlsx'],
    );

    if (result != null) {
      File file = File(result.files.single.path!);
      String fileExtension = result.files.single.extension!;
      if (fileExtension == 'csv') {
        File file = File(result.files.single.path!);
        String csvContent = await file.readAsString();
        List<List<dynamic>> csvData =[];
            // const CsvToListConverter().convert(csvContent);
        int columnCount = csvData[0].length;
        columns = List.generate(columnCount, (_) => []);
        selectedTitleData =
            List.generate(columnCount, (_) => {"key": null, "value": null});
        for (int col = 0; col < columnCount; col++) {
          for (int row = 0; row < csvData.length; row++) {
            columns[col].add(csvData[row][col].toString());
          }
        }

        update();
      } else if (fileExtension == 'xlsx') {
        var bytes = file.readAsBytesSync();
        var excel = Excel.decodeBytes(bytes);
        for (var table in excel.tables.keys) {
          var sheet = excel.tables[table];
          if (sheet != null) {
            int columnCount = sheet.maxColumns;
            columns = List.generate(columnCount, (_) => []);
            selectedTitleData =
                List.generate(columnCount, (_) => {"key": null, "value": null});
            for (var row in sheet.rows) {
              for (int i = 0; i < columnCount; i++) {
                String cellValue = row[i]?.value.toString() ?? '';
                columns[i].add(cellValue);
              }
            }
          }
        }
        update();
      } else {
        Message().toast("Unsupported file type: $fileExtension", error: true);
      }
    }
  }

  /// on Tap Buttons  performs
  changeSelectedItem(String newItem) {
    selectedItem = newItem;
    update();
  }

  addSelectManually(bool value) {
    addManuallyValue = value;
    update();
  }

  Future<void> postData() async {
    setLoading(true);
    User? user = FirebaseAuth.instance.currentUser;
    // Check if all necessary data is selected
    bool allDataSelected =
        selectedTitleData.every((element) => element["key"] != null);
    if (!allDataSelected) {
      Message().toast("Please Select All Data ", alert: true);
      return;
    }
    final finalData = [];
    for (int i = 0; i < columns[0].length; i++) {
      Map<String, String> rowMap = {};
      for (int j = 0; j < selectedTitleData.length; j++) {
        rowMap[selectedTitleData[j]["key"]] = columns[j][i].toString();
      }

      finalData.add(rowMap);
    }
    finalData.removeAt(0);
    for (var data in finalData) {

      // Iterate through each key-value pair in the current item
      for (var entry in data.entries) {
        String key = entry.key;
        dynamic value = entry.value;

        // If the key exists in sendingData, update it
        if (sendingData.containsKey(key)) {
          // Convert value to string if it's not null
          sendingData[key] = value?.toString();
        }
      }
      await dbRef
          .child("data_list/${user?.uid}/data/")
          .push()
          .set(sendingData)
          .then(
            (value) {},
          )
          .onError(
        (error, stackTrace) {
          Message().toast("$error", error: true);
        },
      );
    }
    setLoading(false);
    Get.back();
  }

  /// add Manually data

  addDataManually() async {
    User? user = FirebaseAuth.instance.currentUser;
    bool navigate = true;
    List<String> requiredKeys = ["name", "phone_number"];
    List<String> missingKeys = [];

    // Check if "Name" and "Phone Number" are in `selectedTitleData`.
    for (var key in requiredKeys) {
      if (!selectedTitleData.any((element) => element?["key"] == key)) {
        navigate = false;
        missingKeys.add(key);
      }
    }

    // Check if any element in `selectedTitleData` is null.
    if (selectedTitleData.contains(null)) {
      navigate = false;
    }

    // Check if any text controller is empty.
    for (var controller in textControllers) {
      if (controller.text.isEmpty) {
        navigate = false;
        break;
      }
    }

    if (navigate) {
      setLoading(true);
      // Proceed with adding data

      final tempList = {};
      for (int i = 0; i < selectedTitleData.length; i++) {
        tempList[selectedTitleData[i]['key']] = textControllers[i].text;
      }
      tempList.forEach((key, value) {
        if (sendingData.containsKey(key)) {
          sendingData[key] = value;
        }
      });

      // homeController.addListLeads(finalData,true);

      await dbRef
          .child("data_list/${user?.uid}/data/")
          .push()
          .set(sendingData)
          .then(
        (value) {
          Message().toast("Data Added SuccessFully");
          Get.back();
          setLoading(false);
        },
      ).onError(
        (error, stackTrace) {
          setLoading(false);
          Message().toast("$error", error: true);
        },
      );
    } else {
      // If "Name" or "Phone Number" is missing, show a specific message.
      if (missingKeys.isNotEmpty) {
        // Get.snackbar(
        //   "Alert!",
        //   "Please Select ${missingKeys.join(' and ')}",
        // );
        Message()
            .toast("Please Select ${missingKeys.join(' and ')}", alert: true);
      } else {
        // Get.snackbar(
        //   "Alert!",
        //   "Please Select All Data",
        // );
        Message().toast("Please Select All Data", alert: true);
      }
    }
  }

  // DropDownChangeAble data

  onTapChaneDataDropDown(value, index) {
    if (selectedTitleData[index]["value"] != null) {
      items.add(selectedTitleData[index]);
      for (var element in items) {
        if (element["value"] == value) {
          selectedTitleData[index] = element;
        }
      }
      items.removeWhere(
        (element) => element["value"] == value,
      );
    } else {
      for (var element in items) {
        if (element["value"] == value) {
          selectedTitleData[index] = element;
        }
      }
      items.removeWhere(
        (element) => element["value"] == value,
      );
    }
    update();
  }

  // Private method to set loading state
  void setLoading(bool value) {
    loading = value;
    update();
  }
}
