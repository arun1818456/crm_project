import 'package:crm_project/app/modules/screens/leads/controller/short_by_controller.dart';
import 'package:firebase_database/firebase_database.dart';

import '../../../../../exports.dart';
import '../../menu_drawer/view/drawer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  ShortByController filterController = Get.put(ShortByController());
  @override
  Widget build(BuildContext context) {
    print(
        "//////////////////////////${filterController.selectedType}-----${filterController.selectedFilter}");
    return GetBuilder(
      init: HomeController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            leading: CustomCircularButton(
              onTap: () {
                controller.scaffoldKey.currentState?.openDrawer();
              },
              icon: Icons.menu,
            ),
            actions: [
              CustomCircularButton(
                onTap: () {
                  Get.toNamed(AppRoutes.shortByFilter);
                },
                width: 90,
                row: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Short By"),
                    gap(width: 5),
                    const Image(
                      image: AssetImage(filterIcon),
                      height: 15,
                      width: 15,
                    )
                  ],
                ),
              ),
              Stack(
                children: [
                  CustomCircularButton(
                    onTap: () {
                      Get.toNamed(AppRoutes.notificationScreen);
                    },
                    imagePath: notifications,
                  ),
                  StreamBuilder(
                    stream: controller.notificationStream,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: SizedBox());
                      }
                      if (snapshot.hasData &&
                          snapshot.data!.snapshot.value != null) {
                        Map<dynamic, dynamic> data = snapshot
                            .data!.snapshot.value as Map<dynamic, dynamic>;
                        List<Map<String, dynamic>> notificationsList = [];
                        int unreadCount = 0;
                        data.forEach((key, value) {
                          Map<String, dynamic> item =
                              Map<String, dynamic>.from(value);
                          notificationsList.add(item);
                          if (item['read'] == false) {
                            unreadCount++;
                          }
                        });
                        return unreadCount > 0
                            ? Positioned(
                                right: 10,
                                top: 08,
                                child: Container(
                                  height: 18,
                                  width: 18,
                                  decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.circular(100)),
                                  child: Center(
                                      child: Text(
                                    "$unreadCount",
                                    style: const TextStyle(
                                        fontSize: 9, color: Colors.white),
                                  )),
                                ))
                            : const SizedBox();
                      } else {
                        return const SizedBox();
                      }
                    },
                  ),
                ],
              ),
              CustomCircularButton(
                onTap: () {
                  Get.toNamed(AppRoutes.addLeadDataScreen);
                },
                icon: Icons.add,
              )
            ],
          ),
          key: controller.scaffoldKey,
          body: SafeArea(child: body(controller)),
          drawer: const MyDrawer(),
        );
      },
    );
  }

  Widget body(HomeController controller) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Text(
              "Leads",
              style: w_700.copyWith(fontSize: 30, color: AppColors.blueColor),
            ),
          ),
          gap(height: 10),
          MySearchFieldBox(
            leftPadding: 16,
            rightPadding: 16,
            onChange: (value) {
              controller.searchQuery = value.toLowerCase();
              controller.update();
            },
          ),
          MyFolderTextWidget(
            title: "Unique View",
            onTap: () {
              Get.toNamed(AppRoutes.uniqueViewScreen);
            },
            count: "${controller.uniqueCount}",
          ),
          const Divider(),
          StreamBuilder<DatabaseEvent>(
            stream: controller.dataStream,
            builder: (context, snapshot)  {
              // Check for loading state
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              // Check for error
              else if (snapshot.hasError) {
                return const Center(child: Text('Error loading data'));
              } else if (snapshot.hasData && snapshot.data!.snapshot.value != null) {
                // Parse the data
                Map<dynamic, dynamic> data = snapshot.data!.snapshot.value as Map<dynamic, dynamic>;
                List<Map<String, dynamic>> leadsList = [];
                List<Future> asyncOperations = [];
                data.forEach((key, value) {
                  Map<String, dynamic> item = Map<String, dynamic>.from(value);
                  item['id'] = key;
                  leadsList.add(item);
                });
                if (leadsList.isEmpty) {
                  return const Center(child: Text('No List Found'));
                }
                // Filter based on the search query (name or phone number)
                List<Map<String, dynamic>> filteredLeads = leadsList.where((lead) {
                  String name = lead['name']?.toString().toLowerCase() ?? '';
                  String phone = lead['phone_number']?.toString().toLowerCase() ?? '';
                  return name.contains(controller.searchQuery) ||
                      phone.contains(controller.searchQuery);
                }).toList();

                // Sort the filtered leads by timestamp (descending order)
                filteredLeads.sort((a, b) {
                  DateTime dateA = DateTime.parse(a['time_stamp']);
                  DateTime dateB = DateTime.parse(b['time_stamp']);
                  return dateB.compareTo(dateA); // Sort in descending order
                });

// Sort the filtered leads based on Lead Upload Date if the selectedFilter is "Lead Upload Date"
                if (filterController.selectedFilter == "Lead Upload Date") {
                  if (filterController.selectedType == "Newest to Oldest") {
                    // Sort by time_stamp in descending order (Newest to Oldest)
                    filteredLeads.sort((a, b) {
                      DateTime dateA = DateTime.parse(a['time_stamp']);
                      DateTime dateB = DateTime.parse(b['time_stamp']);
                      return dateB.compareTo(dateA); // Newest to Oldest
                    });
                  } else if (filterController.selectedType == "Oldest to Newest") {
                    // Sort by time_stamp in ascending order (Oldest to Newest)
                    filteredLeads.sort((a, b) {
                      DateTime dateA = DateTime.parse(a['time_stamp']);
                      DateTime dateB = DateTime.parse(b['time_stamp']);
                      return dateA.compareTo(dateB); // Oldest to Newest
                    });
                  }
                }
//////////////////////////////////////////////////////////////////////////////////////////////////////////

                else if (filterController.selectedFilter == "Interaction Date") {
                  List<Map<String,dynamic>>  tempraroryListToChangeData=[];
                  for (var element in filteredLeads) {
                    // Add the Future returned by the async function directly
                    asyncOperations.add(Future(() async {
                      final dbRef = FirebaseDatabase.instance.ref();
                      var user = FirebaseAuth.instance.currentUser?.uid;
                      var responseSnapshot = await dbRef.child("lead_response/$user/${element["phone_number"].split(".")[0]}/").once();
                      if (responseSnapshot.snapshot.value != null) {
                        // If response exists, update the interaction date
                        var responseData = responseSnapshot.snapshot.value as Map<dynamic, dynamic>;
                        List temp = [];

                        // Loop through the response and prepare the temp list
                        responseData.forEach((key, value) {
                          Map<String, dynamic> item = Map<String, dynamic>.from(value);
                          item['id'] = key;
                          temp.add(item);
                        });
                        // Extract the interaction date and update the element
                        String interactionDate = temp[0]["create_at"].toString().replaceAll("T", " ");
                        element["last_interaction"] = interactionDate;
                        tempraroryListToChangeData.add(element);
                        print("interactionDate   ${interactionDate}");
                      }
                    }));
                    filteredLeads=tempraroryListToChangeData;
                    if (filterController.selectedType == "Newest to Oldest") {
                      print("xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx");
                      filteredLeads.sort((a, b) {
                        DateTime dateA = DateTime.parse(a['last_interaction']);
                        DateTime dateB = DateTime.parse(b['last_interaction']);
                        return dateB.compareTo(dateA); // Newest to Oldest
                      });
                    } else if (filterController.selectedType == "Oldest to Newest") {
                      print("yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy");
                      filteredLeads.sort((a, b) {
                        DateTime dateA = DateTime.parse(a['last_interaction']);
                        DateTime dateB = DateTime.parse(b['last_interaction']);
                        return dateA.compareTo(dateB); // Oldest to Newest
                      });
                    }
                  }
                }

              ////////////////////////////////////////////////////////////////////////////////////////////////
                else if(filterController.selectedFilter == "Uncontacted Lead"){
                  List<Map<String,dynamic>>  tempraroryListToChangeData=[];
                  for (var element in filteredLeads) {
                    // Add the Future returned by the async function directly
                    asyncOperations.add(Future(() async {
                      final dbRef = FirebaseDatabase.instance.ref();
                      var user = FirebaseAuth.instance.currentUser?.uid;
                      var responseSnapshot = await dbRef.child("lead_response/$user/${element["phone_number"].split(".")[0]}/").once();
                      if (responseSnapshot.snapshot.value == null) {
                        tempraroryListToChangeData.add(element);
                      }
                    }));
                    filteredLeads=tempraroryListToChangeData;
                    if (filterController.selectedType == "Newest to Oldest") {
                      print("xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx");
                      filteredLeads.sort((a, b) {
                        DateTime dateA = DateTime.parse(a['last_interaction']);
                        DateTime dateB = DateTime.parse(b['last_interaction']);
                        return dateB.compareTo(dateA); // Newest to Oldest
                      });
                    } else if (filterController.selectedType == "Oldest to Newest") {
                      print("yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy");
                      filteredLeads.sort((a, b) {
                        DateTime dateA = DateTime.parse(a['last_interaction']);
                        DateTime dateB = DateTime.parse(b['last_interaction']);
                        return dateA.compareTo(dateB); // Oldest to Newest
                      });
                    }
                  }
                }
/////////////////////////////////////////////////////////////////////////////////////
                else if(filterController.selectedFilter == "Missed Task"){
                  List<Map<String,dynamic>>  tempraroryListToChangeData=[];
                  for (var element in filteredLeads) {
                    // Add the Future returned by the async function directly
                    asyncOperations.add(Future(() async {
                      final dbRef = FirebaseDatabase.instance.ref();
                      var user = FirebaseAuth.instance.currentUser?.uid;
                      var responseSnapshot = await dbRef.child("lead_response/$user/${element["phone_number"].split(".")[0]}/").once();
                      if (responseSnapshot.snapshot.value != null) {
                        // If response exists, update the interaction date
                        var responseData = responseSnapshot.snapshot.value as Map<dynamic, dynamic>;
                        List temp = [];

                        // Loop through the response and prepare the temp list
                        responseData.forEach((key, value) {
                          Map<String, dynamic> item = Map<String, dynamic>.from(value);
                          item['id'] = key;
                            temp.add(item);
                        });
                       for (var ele in temp) {
                         if(ele["title"]=="Task Missed"){
                           tempraroryListToChangeData.add(element);
                           break;
                         }
                       }
                      }
                    }));
                    filteredLeads=tempraroryListToChangeData;
                    if (filterController.selectedType == "Newest to Oldest") {
                      print("xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx");
                      filteredLeads.sort((a, b) {
                        DateTime dateA = DateTime.parse(a['last_interaction']);
                        DateTime dateB = DateTime.parse(b['last_interaction']);
                        return dateB.compareTo(dateA); // Newest to Oldest
                      });
                    } else if (filterController.selectedType == "Oldest to Newest") {
                      print("yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy");
                      filteredLeads.sort((a, b) {
                        DateTime dateA = DateTime.parse(a['last_interaction']);
                        DateTime dateB = DateTime.parse(b['last_interaction']);
                        return dateA.compareTo(dateB); // Oldest to Newest
                      });
                    }
                  }
                }
////////////////////////////////////////////////////////////////////////////////////////
                else if (filterController.selectedFilter == "Call Counts Per Lead") {
                  // Remove elements where total_calls is 0
                  filteredLeads.removeWhere((element) => element['total_calls'] == 0);

                  if (filterController.selectedType == "High to Low") {
                    filteredLeads.sort((a, b) {
                      // Parse the total_calls field and compare them
                      int totalCallsA = a['total_calls'] ?? 0; // Default to 0 if the field is null
                      int totalCallsB = b['total_calls'] ?? 0; // Default to 0 if the field is null
                      // Sort in descending order (largest number of calls first)
                      return totalCallsB.compareTo(totalCallsA);
                    });
                  } else if (filterController.selectedType == "Low to High") {
                    filteredLeads.sort((a, b) {
                      // Parse the total_calls field and compare them
                      int totalCallsA = a['total_calls'] ?? 0; // Default to 0 if the field is null
                      int totalCallsB = b['total_calls'] ?? 0; // Default to 0 if the field is null
                      // Sort in ascending order (lowest number of calls first)
                      return totalCallsA.compareTo(totalCallsB);
                    });
                  }
                }

///////////////////////////////////////////////////////////////////////////////////////////////
                else if(filterController.selectedFilter == "Missed Task Counts Per Lead"){
                  filteredLeads.removeWhere((element) => element['task_missed'] == 0);

                  if(filterController.selectedType=="High to Low"){
                    print("xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx");
                    filteredLeads.sort((a, b) {
                      // Parse the total_calls field and compare them
                      int totalCallsA = a['task_missed'] ?? 0; // Default to 0 if the field is null
                      int totalCallsB = b['task_missed'] ?? 0; // Default to 0 if the field is null
                      // Sort in descending order (largest number of calls first)
                      return totalCallsB.compareTo(totalCallsA);
                    });
                  }else if (filterController.selectedType=="Low to High"){
                    print("yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy");
                    filteredLeads.sort((a, b) {
                      // Parse the total_calls field and compare them
                      int totalCallsA = a['task_missed'] ?? 0; // Default to 0 if the field is null
                      int totalCallsB = b['task_missed '] ?? 0; // Default to 0 if the field is null
                      // Sort in descending order (largest number of calls first)
                      return totalCallsB.compareTo(totalCallsA);
                    });
                  }
                }

                controller.getUniquePhoneNumberCount(filteredLeads);
                return FutureBuilder(
                  future: Future.wait(asyncOperations),
                  builder: (context, futureSnapshot) {
                    if (futureSnapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }/* else if (futureSnapshot.hasError) {
                      return const Center(child: Text('Error loading data'));
                    } */else {
                      return ListView.separated(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: filteredLeads.length,
                        itemBuilder: (context, index) {
                          var lead = filteredLeads[index];
                          return GestureDetector(
                            onTap: () {
                              Get.toNamed(AppRoutes.callingScreen);
                              Get.put(CallingScreenController()).leadsDetailsModel =
                                  LeadsDetailsModel.fromJson(filteredLeads[index]);
                            },
                            child: CustomListBody(
                              title: lead['name'],
                              date: lead['time_stamp'],
                            ),
                          );
                        },
                        separatorBuilder: (context, index) {
                          return const Divider(
                            height: 15,
                          );
                        },
                      );
                    }
                  },
                );

              } else {
                return const Padding(
                  padding: EdgeInsets.only(top: 100),
                  child: Center(child: Text('No List Found')),
                );
              }
            },
          )
        ],
      ),
    );
  }

}
