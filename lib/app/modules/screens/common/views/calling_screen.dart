import 'package:crm_project/app/data/server/utilities_apis.dart';
import 'package:firebase_database/firebase_database.dart';

import '../../../../../exports.dart';
import '../../../../data/server/lead_response_apis.dart';
import '../../../../data/utils/checking_report_count.dart';
import '../../../../widgets/lead_sharing_bottomsheet_widget.dart';
import '../../../../widgets/response_box_widget.dart';
import '../controllers/call_response_controller.dart';

class CallingScreen extends StatefulWidget {
  const CallingScreen({super.key});

  @override
  State<CallingScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<CallingScreen> {
  List checkIds = [];
  bool showTextField = false;
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: CallingScreenController(),
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            // leading: CustomCircularButton(
            //   onTap: () {
            //     Get.offAllNamed(AppRoutes.mainScreen);
            //   },
            // ),
            centerTitle: true,
            title: Text(
              controller.leadsDetailsModel.name ?? "No Name",
              style: w_700.copyWith(color: AppColors.blueColor, fontSize: 28),
            ),
            actions: [
              MenuButton(
                leadId: controller.leadsDetailsModel.leadId,
              )
            ],
          ),
          body: body(controller),
        );
      },
    );
  }

  Widget body(CallingScreenController controller) {
    LeadsDetailsModel lead = controller.leadsDetailsModel;
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            width: Get.width,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  AppColors.fadeColor.withOpacity(.2), // Lower color
                ],
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Get.toNamed(AppRoutes.addCallData);
                        controller.leadsDetailsModel.totalCalls=(controller.leadsDetailsModel.totalCalls!+1);
                        controller.update();
                        editLeadData(controller.userData.uid!,controller.leadsDetailsModel.leadId!, controller.leadsDetailsModel);
                        checkingCount(totalCalls: true);

                        // try {
                        //   launch("tel://${lead.phoneNumber}");
                        //   Future.delayed(const Duration(seconds: 2), () {
                        //     Get.toNamed(AppRoutes.addCallData);
                        //   });
                        // } catch (e) {
                        //   Message().toast("$e", error: true);
                        // }
                      },
                      child: Column(
                        children: [
                          Image.asset(
                            phone,
                            height: 40,
                            width: 40,
                          ),
                          gap(height: 5),
                          Text(
                            "Call",
                            style: w_600.copyWith(fontSize: 14),
                          )
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        whatsapp("${lead.phoneNumber}");
                      },
                      child: Column(
                        children: [
                          Image.asset(
                            whatsappIcon,
                            height: 40,
                            width: 40,
                          ),
                          gap(height: 5),
                          Text(
                            "Whatsapp",
                            style: w_600.copyWith(fontSize: 14),
                          )
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () async {
                        // final Uri emailLaunchUri = Uri(
                        //   scheme: 'mailto',
                        //   path: lead.emailAddress,
                        //   query: '$body',
                        // );
                        //
                        // if (await canLaunch(emailLaunchUri.toString())) {
                        //   await launch(emailLaunchUri.toString());
                        // } else {
                        //   Message().toast("Could not launch email client", error: true);
                        // }
                      },
                      child: Column(
                        children: [
                          Image.asset(
                            emailIcon,
                            height: 40,
                            width: 40,
                          ),
                          gap(height: 5),
                          Text(
                            "Email",
                            style: w_600.copyWith(fontSize: 14),
                          )
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () async {
                        final Uri smsLaunchUri = Uri(
                          scheme: 'sms',
                          path: lead.phoneNumber,
                          queryParameters: {'body': ""},
                        );

                        if (await canLaunch(smsLaunchUri.toString())) {
                          await launch(smsLaunchUri.toString());
                        } else {
                          // Handle the error if the messaging app cannot be opened
                          print("Could not launch SMS client");
                        }
                      },
                      child: Column(
                        children: [
                          Image.asset(
                            messageIcon,
                            height: 40,
                            width: 40,
                          ),
                          gap(height: 5),
                          Text(
                            "Text",
                            style: w_600.copyWith(fontSize: 14),
                          )
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Message()
                            .toast("Not Added Alternative Number", alert: true);
                        // whatsapp("${data["phone_number"]}");
                      },
                      child: Column(
                        children: [
                          Image.asset(
                            altNumberIcon,
                            height: 40,
                            width: 40,
                          ),
                          gap(height: 5),
                          Text(
                            "Alt Call",
                            style: w_600.copyWith(fontSize: 14),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
                gap(height: 20),
                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        controller.barStatus(0);
                      },
                      child: Column(
                        children: [
                          Text(
                            "Lead History",
                            style: w_600.copyWith(fontSize: 14),
                          ),
                          Container(
                            margin: const EdgeInsets.only(top: 5),
                            height: 10,
                            width: 80,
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
                    gap(width: 6),
                    InkWell(
                      onTap: () {
                        controller.barStatus(1);
                      },
                      child: Column(
                        children: [
                          Text(
                            "About",
                            style: w_600.copyWith(fontSize: 14),
                          ),
                          Container(
                            margin: const EdgeInsets.only(top: 5),
                            height: 10,
                            width: 60,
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
                    gap(width: 6),
                    InkWell(
                      onTap: () {
                        controller.barStatus(2);
                      },
                      child: Column(
                        children: [
                          Text(
                            "Lead Report",
                            style: w_600.copyWith(fontSize: 14),
                          ),
                          Container(
                            margin: const EdgeInsets.only(top: 5),
                            height: 10,
                            width: 80,
                            decoration: BoxDecoration(
                                color: controller.barStatusData == 2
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
                )
              ],
            ),
          ),
          if (controller.barStatusData == 0)
            leadHistoryBody(controller)
          else if (controller.barStatusData == 1)
            aboutBody(controller)
          else
            leadReportBody(controller)
        ],
      ),
    );
  }

  whatsapp(contact) async {
    String message = "*Hi Name !  \n \n* Vikram Singh this side *!* ";
    var androidUrl = "whatsapp://send?phone=+91$contact&text=$message";
    var iosUrl = "https://wa.me/$contact?text=${Uri.parse(message)}";

    try {
      if (Platform.isIOS) {
        await launchUrl(Uri.parse(iosUrl));
      } else {
        await launchUrl(Uri.parse(androidUrl));
      }
    } on Exception {
      Message().toast("WhatsApp is not installed.", alert: true);
      if (Platform.isAndroid) {
        await launch(
            "https://play.google.com/store/apps/details?id=com.whatsapp");
      } else {
        await launch(
            "https://apps.apple.com/app/whatsapp-messenger/id310633997");
      }
    }
  }

  String todayDate() {
    DateTime now = DateTime.now();

    // Extract day, month, and year
    String day = now.day.toString().padLeft(2, '0');
    String month = now.month.toString().padLeft(2, '0');
    String year = now.year.toString();
    String formattedDate = "$day/$month/$year";
    return formattedDate;
  }

  Widget leadHistoryBody(CallingScreenController controller) {
    controller.onInit();
    return StreamBuilder<DatabaseEvent>(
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
          // Parse the data
          Map<dynamic, dynamic> data =
              snapshot.data!.snapshot.value as Map<dynamic, dynamic>;
          List<Map<String, dynamic>> responseList = [];
          data.forEach((key, value) {
            Map<String, dynamic> item = Map<String, dynamic>.from(value);
            item['id'] = key; // Add the entry ID to the item
            responseList.add(item);
          });

          if (responseList.isEmpty) {
            return noResponceData();
          }

          responseList.sort((a, b) {
            DateTime dateA = DateTime.parse(a['create_at'] as String);
            DateTime dateB = DateTime.parse(b['create_at'] as String);
            return dateB.compareTo(dateA);
          });

          for (var element in responseList) {
            if (element["follow_up_date"] != "") {
              var date = element["follow_up_date"];
              print(
                  "----------------------  ${element["follow_up_date"]}  ${element["follow_up_time"]}");
              // DateTime aaa = DateTime.parse("${element["follow_up_date"].toString().split(" ").first} ${element["follow_up_time"]}:00:");
              // print("parsedDate  --$aaa");
              DateTime parsedDate = DateTime.parse(date);
              List<String> timeParts = element["follow_up_time"].split(':');
              int hours = int.parse(timeParts[0]);
              int minutes = int.parse(timeParts[1]);
              DateTime combinedDateTime = DateTime(
                parsedDate.year,
                parsedDate.month,
                parsedDate.day,
                hours,
                minutes,
              );
              DateTime today = DateTime.now();
              // for Stage page show ------------------------------------------
              if (element["is_stage_start"] == true) {
                Get.put(CallResponseController()).isStage =
                    element["is_stage_start"];
              }

              ///---------------------------------------------------

              if (combinedDateTime.isBefore(today) && element["is_follow_done"] == false) {
                if (!checkIds.contains(element["id"])) {
                  checkIds.add(element["id"]);
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    showCustomDialog(
                        id: element["id"],
                        initRes: element["init_response"],
                        callController: controller,
                        followUpDate: element["follow_up_date"],
                        time: element["follow_up_time"]);
                  });
                }
              }
            }
          }

          return ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: responseList.length,
            itemBuilder: (BuildContext context, int index) {
              var data = responseList[index];
              return ResponseBoxWidget(
                color: data["type"] == "done_task"
                    ? AppColors.blueColor
                    : data["type"] == "miss_task"
                        ? AppColors.redColor
                        : AppColors.resGrey,
                title: data["title"],
                type: data["type"],
                taskName: data["init_response"],
                createAt: data["create_at"],
                followUpDate: changeDate(data["follow_up_date"].toString()),
                followUpTime: data["follow_up_time"],
                response: data["note"],
              );
            },
          );
        } else {
          return noResponceData();
        }
      },
    );
  }

  Widget aboutBody(CallingScreenController controller) {
    var data = controller.leadsDetailsModel;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (data.title != "")
            RichText(
                text: TextSpan(children: [
              TextSpan(
                  text: "Title:          ",
                  style: w_600.copyWith(
                    fontSize: 18,
                  )),
              TextSpan(
                  text: data.title,
                  style: w_500.copyWith(
                    fontSize: 18,
                  )),
            ])),
          // name
          RichText(
              text: TextSpan(children: [
            TextSpan(
                text: "Name:          ",
                style: w_600.copyWith(
                  fontSize: 18,
                )),
            TextSpan(
                text: data.name ?? "No Name",
                style: w_500.copyWith(
                  fontSize: 18,
                ))
          ])),
          if (data.age != "")
            RichText(
                text: TextSpan(children: [
              TextSpan(
                  text: "Age:             ",
                  style: w_600.copyWith(
                    fontSize: 18,
                  )),
              TextSpan(
                  text: data.age,
                  style: w_500.copyWith(
                    fontSize: 18,
                  )),
            ])),
          // phone Number
          RichText(
              text: TextSpan(children: [
            TextSpan(
                text: "Mobile:        ",
                style: w_600.copyWith(
                  fontSize: 18,
                )),
            TextSpan(
                text: data.phoneNumber.toString().split(".")[0],
                style: w_500.copyWith(
                  fontSize: 18,
                )),
          ])),
          if (data.city != "")
            RichText(
                text: TextSpan(children: [
              TextSpan(
                  text: "City:             ",
                  style: w_600.copyWith(
                    fontSize: 18,
                  )),
              TextSpan(
                  text: data.city,
                  style: w_500.copyWith(
                    fontSize: 18,
                  )),
            ])),
          if (data.companyName != "")
            RichText(
                text: TextSpan(children: [
              TextSpan(
                  text: "Company:    ",
                  style: w_600.copyWith(
                    fontSize: 18,
                  )),
              TextSpan(
                  text: data.companyName,
                  style: w_500.copyWith(
                    fontSize: 18,
                  )),
            ])),
          if (data.address != "")
            RichText(
                text: TextSpan(children: [
              TextSpan(
                  text: "Address:      ",
                  style: w_600.copyWith(
                    fontSize: 18,
                  )),
              TextSpan(
                  text: data.address,
                  style: w_500.copyWith(
                    fontSize: 18,
                  )),
            ])),

          if (data.emailAddress != "")
            RichText(
                text: TextSpan(children: [
              TextSpan(
                  text: "Mail:            ",
                  style: w_600.copyWith(
                    fontSize: 18,
                  )),
              TextSpan(
                  text: data.emailAddress,
                  style: w_500.copyWith(
                    fontSize: 18,
                  )),
            ])),
          if (data.industry != "")
            RichText(
                text: TextSpan(children: [
              TextSpan(
                  text: "Industry:      ",
                  style: w_600.copyWith(
                    fontSize: 18,
                  )),
              TextSpan(
                  text: data.industry,
                  style: w_500.copyWith(
                    fontSize: 18,
                  )),
            ])),
          if (data.postalCode != "")
            RichText(
                text: TextSpan(children: [
              TextSpan(
                  text: "Postal Code:   ",
                  style: w_600.copyWith(
                    fontSize: 18,
                  )),
              TextSpan(
                  text: data.postalCode,
                  style: w_500.copyWith(
                    fontSize: 18,
                  )),
            ])),
          if (data.customerId != "")
            RichText(
                text: TextSpan(children: [
              TextSpan(
                  text: "Customer Id:   ",
                  style: w_600.copyWith(
                    fontSize: 18,
                  )),
              TextSpan(
                  text: data.customerId,
                  style: w_500.copyWith(
                    fontSize: 18,
                  )),
            ])),

          if (data.lastContacted != "")
            RichText(
                text: TextSpan(children: [
              TextSpan(
                  text: "Last Contact:   ",
                  style: w_600.copyWith(
                    fontSize: 18,
                  )),
              TextSpan(
                  text: data.lastContacted,
                  style: w_500.copyWith(
                    fontSize: 18,
                  )),
            ])),
          if (data.leadSource != "")
            RichText(
                text: TextSpan(children: [
              TextSpan(
                  text: "Lead Source:   ",
                  style: w_600.copyWith(
                    fontSize: 18,
                  )),
              TextSpan(
                  text: data.leadSource,
                  style: w_500.copyWith(
                    fontSize: 18,
                  )),
            ])),
          if (data.stateRegion != "")
            RichText(
                text: TextSpan(children: [
              TextSpan(
                  text: "Stage Reason:   ",
                  style: w_600.copyWith(
                    fontSize: 18,
                  )),
              TextSpan(
                  text: data.stateRegion,
                  style: w_500.copyWith(
                    fontSize: 18,
                  )),
            ])),
          if (data.nextFollowUpDate != "")
            RichText(
                text: TextSpan(children: [
              TextSpan(
                  text: "Next Follow Up:   ",
                  style: w_600.copyWith(
                    fontSize: 18,
                  )),
              TextSpan(
                  text: data.nextFollowUpDate,
                  style: w_500.copyWith(
                    fontSize: 18,
                  )),
            ])),
          if (data.opportunityStage != "")
            RichText(
                text: TextSpan(children: [
              TextSpan(
                  text: "Opportunity Stage:   ",
                  style: w_600.copyWith(
                    fontSize: 18,
                  )),
              TextSpan(
                  text: data.opportunityStage,
                  style: w_500.copyWith(
                    fontSize: 18,
                  )),
            ])),
          if (data.revenuePotential != "")
            RichText(
                text: TextSpan(children: [
              TextSpan(
                  text: "Revenue Potential:   ",
                  style: w_600.copyWith(
                    fontSize: 18,
                  )),
              TextSpan(
                  text: data.revenuePotential,
                  style: w_500.copyWith(
                    fontSize: 18,
                  )),
            ])),
          gap(height: 15),
          if (data.notes != "" && showTextField == false)
            Row(
              children: [
                RichText(
                    text: TextSpan(children: [
                  TextSpan(
                      text: "Notes :- \n",
                      style: w_700.copyWith(
                          fontSize: 20, fontWeight: FontWeight.w600)),
                  TextSpan(
                      text: data.notes,
                      style: w_400.copyWith(
                          fontSize: 20, decoration: TextDecoration.overline)),
                ])),
                IconButton(
                    onPressed: () {
                      showTextField = true;
                      controller.noteController.text = data.notes!;
                      setState(() {});
                    },
                    icon: const Icon(Icons.edit))
              ],
            )
          else
            MyTextFieldForm(
              tfController: controller.noteController,
              hintText: "Write Anything",
              containerHeight: 42,
              topPadding: 30,
              rightPadding: Get.width * 0.2,
              onTap: () {
                setState(() {
                  showTextField = true;
                });
              },
            ),
          if (showTextField == true)
            CustomButton(
              topPadding: 15,
              onPressed: () {
                showTextField = false;
                setState(() {});
                controller.onTapNote();
              },
              text: "Note",
              width: Get.width / 2 - 50,
              buttonHeight: 35,
              color: AppColors.blueColor,
              textColor: AppColors.whiteColor,
            ),
        ],
      ),
    );
  }

  Widget leadReportBody(CallingScreenController controller) {
    var data = controller.leadsDetailsModel;
    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Report",
            style: w_700.copyWith(fontSize: 25, color: AppColors.blueColor),
          ),
          Text(
            "Total Calls : ${data.totalCalls}",
            style: w_500.copyWith(fontSize: 18),
          ),
          Text(
            "Talking Calls : ${data.talkingCalls}",
            style: w_500.copyWith(fontSize: 18),
          ),
          Text(
            "Call Missed : ${data.callMissed}",
            style: w_500.copyWith(fontSize: 18),
          ),
          Text(
            "Task Missed: ${data.taskMissed}",
            style: w_500.copyWith(fontSize: 18),
          ),
          Text(
            "Meetings : ${data.meetings}",
            style: w_500.copyWith(fontSize: 18),
          ),
          Text(
            "Trial : ${data.trial == true ? "Yes" : "No"}",
            style: w_500.copyWith(fontSize: 18),
          ),
          Text(
            "Sales Cycle Length : Pending..",
            style: w_500.copyWith(fontSize: 18),
          ),
          Text(
            "Lead Status: ",
            style: w_700.copyWith(fontSize: 25, color: AppColors.blueColor),
          ),
          SizedBox(
            height: 140,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(
                  width: Get.width / 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      showBarWidget("Closed", "Closed"==checkConditionForStatus(controller)),
                      gap(height: 5),
                      showBarWidget("Hot", "Hot"==checkConditionForStatus(controller)),
                      gap(height: 5),
                      showBarWidget("Warm", "Warm"==checkConditionForStatus(controller)),
                      gap(height: 5),
                      showBarWidget("Cold", "Cold"==checkConditionForStatus(controller)),
                    ],
                  ),
                ),
                Container(
                  width: 5,
                  decoration: BoxDecoration(
                      color: AppColors.blueColor,
                      borderRadius: BorderRadius.circular(15)),
                ),
                const Spacer(),
                Image.asset(
                  appLogo,
                  height: 100,
                  width: 100,
                )
              ],
            ),
          )
        ],
      ),
    );
  }
  checkConditionForStatus(CallingScreenController controller){
    if(controller.leadsDetailsModel.isLeadClosed==true){
      return "Closed";
    }else if(controller.leadsDetailsModel.meetings!>=2){
      return "Warm";
    }else if(controller.leadsDetailsModel.talkingCalls!>=5&&controller.leadsDetailsModel.meetings!>3&&controller.leadsDetailsModel.trial==false){
      return "Hot";
    }else{
      return "Cold";
    }
  }
  showBarWidget(String text, bool value) {
    return Row(
      children: [
        Text(
          text,
          style: w_700,
        ),
        const Spacer(),
        if (value == true)
          Container(
              height: 30,
              width: 30,
              constraints: const BoxConstraints(),
              // margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: AppColors.blueColor),
              child: const Center(
                  child: Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 20,
                color: AppColors.whiteColor,
              ))),
        if (value == true)
          Container(
            color: AppColors.blueColor,
            height: 4,
            width: 40,
          )
      ],
    );
  }

  Widget noResponceData() {
    return Container(
      height: 60,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 38),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
      width: Get.width,
      decoration: BoxDecoration(
        color: AppColors.fadeColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Center(
        child: Text("Not Response Yet"),
      ),
    );
  }

  void showCustomDialog(
      {required CallingScreenController callController,
      required String followUpDate,
      required String time,
      required String initRes,
      required String id}) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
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
                callController.leadsDetailsModel.name ?? "",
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
                  convertToAMPM(time),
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
                              leadPhn: callController.leadsDetailsModel.phoneNumber!
                                  .split(".")[0],
                              type: "done_task",
                              reminder: "",
                              followUpTime: time,
                              isFollowUpDone: true,
                              followUpDate: followUpDate);
                          callController.leadsDetailsModel.meetings=callController.leadsDetailsModel.meetings!+1;
                          callController.update();
                          editLeadData(
                              callController.userData.uid!,
                              callController.leadsDetailsModel.leadId!,
                              callController.leadsDetailsModel);
                          upDateLeadResponse(
                              leadId: id,
                              phoneId: callController.leadsDetailsModel.phoneNumber!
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
                          createNewResponseData(
                              initResponse: initRes,
                              note: "",
                              title: "Task Missed",
                              leadPhn: callController.leadsDetailsModel.phoneNumber!
                                  .split(".")[0],
                              type: "miss_task",
                              reminder: "",
                              isFollowUpDone: true,
                              followUpTime: time,
                              followUpDate: followUpDate);
                          callController.leadsDetailsModel.taskMissed=callController.leadsDetailsModel.taskMissed!+1;
                          callController.update();
                          editLeadData(
                              callController.userData.uid!,
                              callController.leadsDetailsModel.leadId!,
                              callController.leadsDetailsModel);
                          upDateLeadResponse(
                              leadId: id,
                              phoneId: callController.leadsDetailsModel.phoneNumber!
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

  String convertToAMPM(String time) {
    // Split the time into hours and minutes
    List<String> parts = time.split(':');
    int hour = int.parse(parts[0]);
    String minute = parts[1];

    // Determine AM/PM and adjust hour
    String period = hour >= 12 ? 'PM' : 'AM';
    hour = hour % 12; // Convert hour to 12-hour format
    hour = hour == 0 ? 12 : hour; // Handle midnight as 12

    // Format and return the time in AM/PM format
    return '$hour:$minute $period';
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

class MenuButton extends StatelessWidget {
  final String? leadId;
  const MenuButton({super.key, this.leadId});

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(CallingScreenController());
    return PopupMenuButton<String>(
      onSelected: (String value) {
        if (value == "delete") {
          deleteCustomDialog(
              id: controller.leadsDetailsModel.leadId ?? "",
              userid: controller.userData.uid!);
        } else if (value == "edit") {
          Get.toNamed(AppRoutes.editLeadScreen);
        } else if (value == "share") {
          showModalBottomSheet(
            context: context,
            builder: (BuildContext context) {
              return LeadSharingBottomSheetWidget(
                adminId: controller.userData.adminUid!,
                myId: controller.userData.uid!,
                leadId: controller.leadsDetailsModel.leadId ?? "",
                myName: controller.userData.name!,
              );
            },
          );
        }
        // Handle the selection
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Selected: $value')),
        );
      },
      itemBuilder: (BuildContext context) {
        return [
          const PopupMenuItem<String>(
            value: 'edit',
            child: Text('Edit'),
          ),
          const PopupMenuItem<String>(
            value: 'delete',
            child: Text('Delete'),
          ),
          const PopupMenuItem<String>(
            value: 'share',
            child: Text('Share'),
          ),
        ];
      },
      child: const IconButton(
          onPressed: null,
          icon: Icon(
            Icons.more_vert_outlined,
            color: AppColors.blueColor,
          )),
    );
  }

  void deleteCustomDialog({
    required String id,
    required String userid,
  }) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppColors.blueColor,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          actionsAlignment: MainAxisAlignment.spaceBetween,
          alignment: Alignment.center,
          actionsPadding: EdgeInsets.zero,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Alert",
                style: w_500.copyWith(
                  fontSize: 25,
                  color: AppColors.whiteColor.withOpacity(0.5),
                ),
              ),
            ],
          ),
          content: SizedBox(
            height: 150,
            child: Column(
              children: [
                Text(
                  "Are You sure want to delete this lead",
                  style: w_500.copyWith(
                    fontSize: 25,
                    color: AppColors.whiteColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(
                  height: 20,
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
                        onPressed: () async {
                          DatabaseReference dbRef =
                              FirebaseDatabase.instance.ref();
                          await dbRef
                              .child("data_list/$userid/data/$leadId")
                              .remove();
                          Get.back();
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
}
