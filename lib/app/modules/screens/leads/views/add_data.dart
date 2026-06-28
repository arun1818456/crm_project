import 'package:dropdown_search/dropdown_search.dart';
import '../../../../../exports.dart';

class AddLeadDataScreen extends StatefulWidget {
  const AddLeadDataScreen({super.key});

  @override
  State<AddLeadDataScreen> createState() => _AddLeadDataScreenState();
}

class _AddLeadDataScreenState extends State<AddLeadDataScreen> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: AddLeadDataController(),
      builder: (controller) {
        return LoadingPage(
          loading: controller.loading,
          child: Scaffold(
            appBar: AppBar(
              leading: CustomCircularButton(
                onTap: controller.addManuallyValue
                    ? () {
                        controller.addSelectManually(false);
                      }
                    : () {
                        Get.back();
                      },
              ),
              actions: controller.addManuallyValue == true
                  ? [
                      TextButton(
                          onPressed: () {
                            controller.addDataManually();
                          },
                          child: Text(
                            "Import",
                            style: w_600.copyWith(
                                fontSize: 16, color: AppColors.blueColor),
                          )),
                      gap(width: 20)
                    ]
                  : [],
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: controller.columns.isEmpty
                  ? controller.addManuallyValue == true
                      ? manualBody(controller)
                      : buttonBody(controller)
                  : body(controller),
            ),
          ),
        );
      },
    );
  }

  Widget body(AddLeadDataController controller) {
    return Column(
      children: [
        Text(
          "Help us read it",
          style: w_700.copyWith(fontSize: 30, color: AppColors.blueColor),
        ),
        gap(height: 20),
        controller.columns.isEmpty
            ? const Center(child: Text('No data loaded.'))
            : ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: controller.columns.length,
                itemBuilder: (context, index) {
                  var data = controller.columns[index];
                  var list = controller.items;
                  return Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        height: 51,
                        width: Get.width,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            border: Border.all(
                                color: AppColors.blackColor, width: .7)),
                        child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              data[0],
                              style: w_500,
                            )),
                      ),
                      DropdownSearch(
                        items:
                            List.generate(list.length, (i) => list[i]["value"]),
                        popupProps: PopupProps.menu(
                          showSearchBox: true,
                          fit: FlexFit.loose,
                          title: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              'Search Find Key',
                              style: w_500.copyWith(color: AppColors.blueColor),
                            ),
                          ),
                          constraints: const BoxConstraints(maxHeight: 300),
                        ),
                        onChanged: (v) {
                          controller.onTapChaneDataDropDown(v, index);
                        },
                        dropdownDecoratorProps: DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: controller.selectedTitleData[index] !=
                                          null
                                      ? AppColors.fadeColor
                                      : AppColors.redColor,
                                  width: 1.5), // Border color and width
                              borderRadius: BorderRadius.circular(5),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: AppColors.fadeColor, width: 1.5),
                              borderRadius: BorderRadius.circular(5),
                            ),
                          ),
                        ),
                      ),
                      gap(height: 20),
                    ],
                  );
                },
              ),
        CustomButton(
            topPadding: Get.height * 0.05,
            border: true,
            onPressed: () {
              controller.postData();
            },
            text: "Save Data"),
      ],
    );
  }

  Widget manualBody(AddLeadDataController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        gap(height: 10),
        Text(
          "Add Manually",
          style: w_700.copyWith(fontSize: 30, color: AppColors.blueColor),
        ),
        gap(height: 20),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: controller.textControllers.length,
          itemBuilder: (context, index) {
            return /*index < 2
                ? columnManualData(index)
                :*/
                Row(
              children: [
                Expanded(child: columnManualData(index,controller)),
                if (controller.textControllers.length > 2)
                  Container(
                      margin: const EdgeInsets.symmetric(horizontal: 10),
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                          border: Border.all(),
                          borderRadius: BorderRadius.circular(100)),
                      child: IconButton(
                        padding: const EdgeInsets.only(bottom: 0),
                        onPressed: () {
                          if (controller.selectedTitleData[index]["value"] !=
                              null) {
                            controller.items
                                .add(controller.selectedTitleData[index]);
                          }
                          controller.selectedTitleData.removeAt(index);
                          controller.textControllers.removeAt(index);
                          controller.update();
                        },
                        icon: const Icon(Icons.remove),
                      ))
              ],
            );
          },
        ),
        GestureDetector(
          onTap: () {
            controller.textControllers.add(TextEditingController());
            controller.selectedTitleData.add({"key": null, "value": null});
            controller.update();
          },
          child: Container(
            color: Colors.transparent,
            child: Column(
              children: [
                Container(
                    margin: const EdgeInsets.only(bottom: 5),
                    height: 32,
                    width: 32,
                    decoration: BoxDecoration(
                        border: Border.all(),
                        borderRadius: BorderRadius.circular(100)),
                    child: const Icon(Icons.add)),
                const Text("ADD")
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget buttonBody(AddLeadDataController controller) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Contacts File",
          style: w_700.copyWith(fontSize: 30, color: AppColors.blueColor),
        ),
        CustomButton(
            topPadding: Get.height * 0.1,
            bottomPadding: 5,
            border: true,
            onPressed: controller.pickAndReadExcelFile1,
            text: "Choose File"),
        const Text(
          "All .csv, xlsx file types \nare supported",
          textAlign: TextAlign.center,
        ),
        CustomButton(
          topPadding: 35,
          bottomPadding: 5,
          border: true,
          onPressed: () {
            controller.addSelectManually(true);
          },
          text: "Add Manually",
        ),
        const Text(
          "Use this Option to add a singe lead \nor add leads one by one",
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget columnManualData(index,AddLeadDataController controller) {
    var list = controller.items;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            height: 51,
            width: index < 2 ? Get.width : Get.width * 0.75,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: AppColors.blackColor, width: .7)),
            child: TextField(
              controller: controller.textControllers[index],
              decoration: const InputDecoration(
                  border: InputBorder.none, hintText: "Enter Details.."),
              // onChanged: (value) {
              //   controller.manualTxtData[index] = value;
              //   controller.update();
              // },
            )),
        SizedBox(
          width: index < 2 ? Get.width : Get.width * 0.75,
          child: DropdownSearch(
            selectedItem: controller.selectedTitleData[index]["value"],
            items: List.generate(list.length, (i) => list[i]["value"]),
            popupProps: PopupProps.menu(
              showSearchBox: true,
              fit: FlexFit.loose,
              title: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  'Search Find Key',
                  style: w_500.copyWith(color: AppColors.blueColor),
                ),
              ),
              constraints: const BoxConstraints(maxHeight: 300),
            ),
            onChanged: (v) {
              controller.onTapChaneDataDropDown(v, index);
            },
            dropdownDecoratorProps: DropDownDecoratorProps(
              dropdownSearchDecoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: controller.selectedTitleData[index] != null
                          ? AppColors.fadeColor
                          : AppColors.redColor,
                      width: 1.5), // Border color and width
                  borderRadius: BorderRadius.circular(5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide:
                      BorderSide(color: AppColors.fadeColor, width: 1.5),
                  borderRadius: BorderRadius.circular(5),
                ),
                hintText: "Select Type",
              ),
            ),
          ),
        ),
        gap(height: 20),
      ],
    );
  }
}
