import 'package:firebase_database/firebase_database.dart';

import '../../../../../exports.dart';

class UniqueScreen extends StatefulWidget {
  const UniqueScreen({
    super.key,
  });

  @override
  State<UniqueScreen> createState() => _UniqueScreenState();
}

class _UniqueScreenState extends State<UniqueScreen> {
  final DatabaseReference dbRef = FirebaseDatabase.instance.ref();
  late Stream<DatabaseEvent> dataStream;
  final TextEditingController _searchController = TextEditingController();
  var userId = Get.put(HomeController().user!.uid);
  var controller = Get.put(UniqueViewController());
  @override
  void initState() {
    super.initState();
    dataStream = dbRef.child("data_list/$userId/data").onValue;
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: UniqueViewController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            leading: const CustomCircularButton(),
          ),
          body: body(),
        );
      },
    );
  }

  Widget body() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Unique View",
              style: w_700.copyWith(fontSize: 30, color: AppColors.blueColor),
            ),
          ),
          MySearchFieldBox(
            leftPadding: 16,
            rightPadding: 16,
            onChange: (value) {
                controller.searchQuery = value.toLowerCase();
                controller.update();
            },
          ),
          SizedBox(
              height: 55,
              width: Get.width,
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 10),
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                itemCount: controller.listData.length,
                itemBuilder: (context, index) {
                  var data = controller.listData;
                  return GestureDetector(
                    onTap: () {
                      controller.onItemTapped(data[index]);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 5),
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      decoration: BoxDecoration(
                          color:
                              controller.currentSelected.value == data[index]
                                  ? AppColors.blueColor
                                  : AppColors.fadeColor,
                          borderRadius: BorderRadius.circular(20)),
                      child: Center(
                          child: Text(
                        data[index],
                        style: w_500.copyWith(
                            color: controller.currentSelected.value ==
                                    data[index]
                                ? AppColors.whiteColor
                                : AppColors.blackColor),
                      )),
                    ),
                  );
                },
              )),
          const Divider(),
          StreamBuilder<DatabaseEvent>(
            stream: dataStream,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              // Check for error
              else if (snapshot.hasError) {
                return const Center(child: Text('Error loading data'));
              } else if (snapshot.hasData &&
                  snapshot.data!.snapshot.value != null) {
                Map<dynamic, dynamic> data = snapshot.data!.snapshot.value as Map<dynamic, dynamic>;
                List<Map<String, dynamic>> leadsList = [];

                data.forEach((key, value) {
                  Map<String, dynamic> item = Map<String, dynamic>.from(value);
                  item['id'] = key;
                  leadsList.add(item);
                });
                if (leadsList.isEmpty) {
                  return const Center(child: Text('No List Found'));
                }

                ////search Query
                List<Map<String, dynamic>> filteredLeads = leadsList.where((lead) {
                  String name = lead['name']?.toString().toLowerCase() ?? '';
                  String phone = lead['phone_number']?.toString().toLowerCase() ?? '';
                  return name.contains(controller.searchQuery) || phone.contains(controller.searchQuery);
                }).toList();
                // Filter for names that appear more than once
                Map<String, int> nameCountMap = {};
                String name = "";
                for (var lead in filteredLeads) {
                  if (controller.currentSelected.value == "Name") {
                    name = lead['name']?.toString() ?? '';
                  } else if (controller.currentSelected.value == "Number") {
                    name = lead['phone_number']?.toString() ?? '';
                  } else if (controller.currentSelected.value == "Location") {
                    name = lead['address']?.toString() ?? '';
                  }
                  if (name.isNotEmpty) {
                    nameCountMap[name] = (nameCountMap[name] ?? 0) + 1;
                  }
                }

                // Only include names that have a count of 2 or more
                List<MapEntry<String, int>> filteredNames = nameCountMap.entries.toList();

                // Sort by count in descending order
                filteredNames.sort((a, b) => b.value.compareTo(a.value));
               return  ListView.separated(
                 addSemanticIndexes: true,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: filteredNames.length,
                  itemBuilder: (context, index) {
                    var entry = filteredNames[index];
                    return GestureDetector(
                      onTap: () {
                        Get.toNamed(AppRoutes.callingScreen);
                        Get.put(CallingScreenController()).leadsDetailsModel  =LeadsDetailsModel.fromJson(leadsList[index]);
                      },
                      child: CustomListBody(
                        title:entry.key.split(".")[0],
                        count: entry.value,
                      ),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return const Divider(
                      height: 15,
                    );
                  },
                );
              } else {
                return const Padding(
                  padding: EdgeInsets.only(top: 100),
                  child: Center(child: Text('No List Found')),
                );
              }
            },
          ),
          const Divider(),
        ],
      ),
    );
  }
}
