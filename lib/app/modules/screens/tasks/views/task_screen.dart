import 'package:crm_project/app/data/utils/checking_report_count.dart';
import 'package:firebase_database/firebase_database.dart';

import '../../../../../exports.dart';
import '../../../../data/server/lead_response_apis.dart';
import '../../../../data/server/utilities_apis.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: TaskController(),
      builder: (controller) {
        return Scaffold(
          body: body(controller),
        );
      },
    );
  }

  Widget body(TaskController controller) {
    List checkIds = [];
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          gap(height: 60),
          Text(
            "Today's Task",
            style: w_600.copyWith(fontSize: 30, color: AppColors.blueColor),
          ),
          Text(
            "${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}",
            style: w_500.copyWith(fontSize: 25, color: AppColors.blueColor),
          ),
          gap(height: 10),
          Row(
            children: [
              InkWell(
                onTap: () {
                  controller.barStatus(0);
                },
                child: Column(
                  children: [
                    Text(
                      "Pending task",
                      style: w_600.copyWith(fontSize: 18),
                    ),
                    Container(
                      margin: const EdgeInsets.only(top: 5),
                      height: 10,
                      width: 90,
                      decoration: BoxDecoration(
                          color: controller.barStatusData == 0
                              ? AppColors.blueColor
                              : Colors.transparent,
                          borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(10),
                              topRight: Radius.circular(10))),
                    )
                  ],
                ),
              ),
              gap(width: 20),
              InkWell(
                onTap: () {
                  controller.barStatus(1);
                },
                child: Column(
                  children: [
                    Text(
                      "All Tasks",
                      style: w_600.copyWith(fontSize: 18),
                    ),
                    Container(
                      margin: const EdgeInsets.only(top: 5),
                      height: 10,
                      width: 80,
                      decoration: BoxDecoration(
                          color: controller.barStatusData == 1
                              ? AppColors.blueColor
                              : Colors.transparent,
                          borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(10),
                              topRight: Radius.circular(10))),
                    )
                  ],
                ),
              ),
            ],
          ),
          const Divider(
            height: 0,
          ),
          StreamBuilder<DatabaseEvent>(
            stream: controller.dataStream,
            builder: (context, snapshot) {
              // Check for loading state
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              // Check for error
              else if (snapshot.hasError) {
                return const Center(child: Text('Error loading data'));
              } else if (snapshot.hasData && snapshot.data!.snapshot.value != null) {
                Map<dynamic, dynamic> data = snapshot.data!.snapshot.value as Map<dynamic, dynamic>;
                List<Map<String, dynamic>> finalPendingData = [];
                List<Map<String, dynamic>> finalDoneData = [];
                var user = FirebaseAuth.instance.currentUser?.uid;
                DateTime today = DateTime.now();

                // Use a Future to await all async calls
                List<Future> asyncOperations = [];

                data.forEach((key, value) {
                  asyncOperations.add(Future(() async {
                    Map<String, dynamic> item = Map<String, dynamic>.from(value);
                    // print("item----------$item");
                    item['id'] = key;
                    // Retrieve lead_response data and check followupdate
                    // print("$key ${item["phone_number"]}  $user");
                    final dbRef = FirebaseDatabase.instance.ref();
                    var responseSnapshot = await dbRef
                        .child("lead_response/$user/${item["phone_number"].split(".")[0]}/")
                        .once();

                    if (responseSnapshot.snapshot.value != null) {
                      var responseData = responseSnapshot.snapshot.value as Map<dynamic, dynamic>;
                      // Parse followup date and compare with today's date
                      responseData.forEach((key2, value) {
                        Map<String, dynamic> item2 = Map<String, dynamic>.from(value);
                        if (item2['follow_up_date'] != "") {
                          DateTime followUpDate = DateTime.parse(item2['follow_up_date']);
                          if (item2["is_follow_done"] == false && item2["type"]!="miss_task"&& item2["type"]!="done_task" &&
                              followUpDate.year == today.year &&
                              followUpDate.month == today.month &&
                              followUpDate.day == today.day) {
                            item["time"] = item2["follow_up_time"];
                            item["label"] = item2["title"];
                            item["is_task_done"]=item2["is_follow_done"];
                            finalPendingData.add(item);

                            // checking for dialog Box---------------
                            List<String> timeParts = item2["follow_up_time"].split(':');
                            int hours = int.parse(timeParts[0]);
                            int minutes = int.parse(timeParts[1]);
                            DateTime parsedDate = DateTime.parse(item2["follow_up_date"]);
                            DateTime combinedDateTime = DateTime(
                              parsedDate.year,
                              parsedDate.month,
                              parsedDate.day,
                              hours,
                              minutes,
                            );

                            if (combinedDateTime.isBefore(today)) {
                              if (!checkIds.contains(item2["id"])) {
                                checkIds.add(key2);
                                WidgetsBinding.instance.addPostFrameCallback((_) {
                                  showCustomDialog(
                                      responseId: key2,
                                      leadId: key,
                                      initRes: item2["init_response"],
                                      followUpDate: item2["follow_up_date"],
                                      time: item2["follow_up_time"],
                                      name: item["name"],
                                     uid: user!,
                                     phoneNumber: item["phone_number"],
                                    leadsDetailsModel: LeadsDetailsModel(
                                      phoneNumber: item["phone_number"],
                                      trial: item["trial"],
                                      title: item["title"],
                                      leadId: item["id"],
                                      talkingCalls: item["talking_calls"],
                                      callMissed: item["call_missed"],
                                      taskMissed: item["task_missed"],
                                      meetings: item["meetings"],
                                      totalCalls: item["total_calls"],
                                      timestamp: item["time_stamp"],
                                      name: item["name"],
                                      revenuePotential: item["revenue_potential"],
                                      opportunityStage: item["opportunity_stage"],
                                      address: item["address"],
                                      assignedTo: item["assigned_to"],
                                      country: item["country"],
                                      notes: item["notes"],
                                      isLeadClosed: item["is_lead_closed"],
                                      city: item["city"],
                                      leadSource: item["lead_source"],
                                      industry: item["industry"],
                                      nextFollowUpDate: item["next_follow_up_date"],
                                      lastContacted: item["last_contacted"],
                                      contactPerson: item["contact_person"],
                                      emailAddress: item["email_address"],
                                      companyName: item["company_name"],
                                      stateRegion: item["state_region"],
                                      customerId: item["customer_id"],
                                      postalCode: item["postal_code"],
                                      leadStatus: item["lead_status"],
                                      age: item["age"],
                                    )
                                  );
                                });
                              }
                          }
                        }
                          //  for all Today task
                          if(followUpDate.year == today.year &&
                              followUpDate.month == today.month &&
                              followUpDate.day == today.day&& item2["type"]!="miss_task"&& item2["type"]!="done_task"){
                            item["time"] = item2["follow_up_time"];
                            item["label"] = item2["title"];
                            item["is_task_done"]=item2["is_follow_done"];
                            finalDoneData.add(item);

                            // checking for dialog Box---------------
                            List<String> timeParts = item2["follow_up_time"].split(':');
                            int hours = int.parse(timeParts[0]);
                            int minutes = int.parse(timeParts[1]);
                            DateTime parsedDate = DateTime.parse(item2["follow_up_date"]);
                            DateTime combinedDateTime = DateTime(
                              parsedDate.year,
                              parsedDate.month,
                              parsedDate.day,
                              hours,
                              minutes,
                            );
                          }
                      }});
                    }
                  }));
                });
                  print("${finalPendingData.length}   ${finalDoneData.length}--------------------------------------------");
                // Wait for all async operations to complete before returning the UI
                return FutureBuilder(
                  future: Future.wait(asyncOperations),
                  builder: (context, futureSnapshot) {
                    if (futureSnapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }/* else if (futureSnapshot.hasError) {
                      return const Center(child: Text('Error loading data'));
                    } */else {
                      print("controller.barStatusData  ---------${controller.barStatusData}");
                      var finalData=controller.barStatusData==0?finalPendingData:finalDoneData;
                      return finalData.isNotEmpty? ListView.separated(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: finalData.length,
                        itemBuilder: (context, index) {
                          var lead = finalData[index];
                          return GestureDetector(
                            onTap: () {
                              Get.toNamed(AppRoutes.callingScreen);
                              Get.put(CallingScreenController()).leadsDetailsModel =
                                  LeadsDetailsModel.fromJson(finalData[index]);
                            },
                            child: CustomListBody(
                              horizontalPadding: 0,
                              bottomLabel:  lead['label'],
                              title: lead['name'],
                              taskScreen: true,
                              isTaskDone: lead["is_task_done"],
                              subtitle:convertToAmPm(lead["time"]),
                            ),
                          );
                        },
                        separatorBuilder: (context, index) {
                          return const Divider(
                            height: 15,
                          );
                        },
                      ) : Padding(
                        padding: const EdgeInsets.only(top: 150),
                        child: Center(child: Text("No${controller.barStatusData==0?"Pending":""} task For Today ")),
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

  String convertToAmPm(String time) {
    // Split the input time string into hour and minute
    List<String> parts = time.split(":");
    int hour = int.parse(parts[0]);
    String minute = parts[1];

    // Determine AM or PM
    String amPm = hour >= 12 ? 'PM' : 'AM';

    // Convert hour to 12-hour format
    if (hour > 12) {
      hour -= 12;
    } else if (hour == 0) {
      hour = 12;  // Handle midnight case
    }

    // Return the formatted time
    return "${hour<10?"0$hour":hour}: ${int.parse(minute)<10?"0$minute":minute} $amPm";
  }

  void showCustomDialog(
      {
        required String followUpDate,
        required String name,
        required String phoneNumber,
        required String time,
        required String initRes,
        required String uid,
        required String responseId,
        required String leadId,
        required LeadsDetailsModel leadsDetailsModel,
      }) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
       // var callController= Get.put(CallingScreenController());
        return AlertDialog(
          backgroundColor: AppColors.blueColor,
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          actionsAlignment: MainAxisAlignment.spaceBetween,
          alignment: Alignment.center,
          actionsPadding: EdgeInsets.zero,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                name,
                style: w_500.copyWith(
                  fontSize: 25,
                  color: AppColors.whiteColor.withOpacity(0.5),
                  fontStyle: FontStyle.italic, // Set the font style to italic
                ),
              )
            ],
          ),
          content: SizedBox(
            height: 160,
            child: Column(
              children: [
                Text(
                  changeDate(followUpDate),
                  style: w_500.copyWith(
                    fontSize: 25,
                    color: AppColors.whiteColor,
                  ),
                ),
                Text(
                  convertToAmPm(time),
                  style: w_600.copyWith(
                    fontSize: 25,
                    color: AppColors.whiteColor,
                  ),
                ),
                Text(
                  "Is This task done ?",
                  style: w_500.copyWith(
                    fontSize: 25,
                    color: AppColors.whiteColor,
                  ),
                ),
                Divider(
                  height: 0,
                  color: AppColors.greyColor,
                ),
                Row(
                  children: [
                    Expanded(
                        child: Center(
                          child: TextButton(
                            child: Text('Yes',
                                style: w_700.copyWith(color: AppColors.whiteColor)),
                            onPressed: () {
                              checkingCount(doneTask: true);
                              createNewResponseData(
                                  initResponse: initRes,
                                  note: "",
                                  title: "Task Done",
                                  leadPhn: phoneNumber
                                      .split(".")[0],
                                  type: "done_task",
                                  reminder: "",
                                  followUpTime: time,
                                  isFollowUpDone: true,
                                  followUpDate: followUpDate
                              );
                             leadsDetailsModel.meetings=leadsDetailsModel.meetings!+1;
                              editLeadData(
                                  uid,
                                  leadId,
                                  leadsDetailsModel
                              );
                              upDateLeadResponse(
                                  leadId: responseId,
                                  phoneId:phoneNumber
                                      .split(".")[0]);
                              Get.back();
                            },
                          ),
                        )),
                    Container(
                      height: 50,
                      width: 1,
                      color: AppColors.greyColor,
                    ),
                    Expanded(
                        child: Center(
                          child: TextButton(
                            child: Text('No',
                                style: w_700.copyWith(color: AppColors.whiteColor)),
                            onPressed: () {
                              checkingCount(missedTask: true);
                              print("calling ");
                              createNewResponseData(
                                  initResponse: initRes,
                                  note: "",
                                  title: "Task Missed",
                                  leadPhn: phoneNumber.split(".")[0],
                                  type: "miss_task",
                                  reminder: "",
                                  isFollowUpDone: true,
                                  followUpTime: time,
                                  followUpDate: followUpDate
                              );
                              leadsDetailsModel.taskMissed=leadsDetailsModel.taskMissed!+1;
                              editLeadData(
                                 uid,
                                 leadId,
                                 leadsDetailsModel);
                              upDateLeadResponse(
                                  leadId: responseId,
                                  phoneId: phoneNumber
                                      .split(".")[0]);
                              Get.back();
                            },
                          ),
                        )),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
  changeDate(String dateTimeString) {
    if (dateTimeString != "") {
      DateTime dateTime = DateTime.parse(dateTimeString);
      String day = dateTime.day.toString().padLeft(2, '0');
      String month = dateTime.month.toString().padLeft(2, '0');
      String year = dateTime.year.toString();

      return "$day/$month/$year";
    }
    return "";
  }
}
