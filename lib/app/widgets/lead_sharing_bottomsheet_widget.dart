import 'dart:math';

import 'package:firebase_database/firebase_database.dart';

import '../../exports.dart';
import '../data/server/push_notification_services.dart';

class LeadSharingBottomSheetWidget extends StatefulWidget {
  final String adminId;
  final String leadId;
  final String myId;
  final String myName;
  const LeadSharingBottomSheetWidget(
      {super.key,
      required this.adminId,
      required this.myId,
      required this.leadId,
      required this.myName});

  @override
  State<LeadSharingBottomSheetWidget> createState() =>
      _LeadSharingBottomSheetWidgetState();
}

class _LeadSharingBottomSheetWidgetState
    extends State<LeadSharingBottomSheetWidget> {
  final CollectionReference _ref =
      FirebaseFirestore.instance.collection("users");
  DatabaseReference dbRef = FirebaseDatabase.instance.ref();
  List<String> myMemberList = [];
  List<String> invalidUserList = [];
  List<Map<String, dynamic>> userProfiles = [];
  late Future<void> loadData;
  List<Map<String, dynamic>> sharingList = [];
  @override
  void initState() {
    super.initState();
    getData();
    loadData = loadServerData();
  }

  loadServerData() async {
    DocumentSnapshot adminDoc = await _ref.doc(widget.adminId).get();
    myMemberList = List<String>.from(adminDoc["team_members"] ?? []);
    await _getUserProfiles(myMemberList);
  }

  Future<void> getData() async {
    try {
      DatabaseReference ref = dbRef.child("lead_sharing/${widget.adminId}/${widget.leadId}");
      DataSnapshot snapshot = await ref.get();
      if (snapshot.exists) {
        print('Data: ${snapshot.value}');
        Map<dynamic, dynamic> data = snapshot.value as Map<dynamic, dynamic>;

        data.forEach((key, value) {
          Map<String, dynamic> item = Map<String, dynamic>.from(value);
          item['id'] = key;
          sharingList.add(item);
        });
      } else {
        print('No data available.');
      }
    } catch (e) {
      print('Error retrieving data: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(
      builder: (context, setState) {
        return Container(
          height: Get.height - 100,
          width: Get.width,
          decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20), topLeft: Radius.circular(20))),
          child: SingleChildScrollView(
            child: Column(
              children: [
                gap(height: 10),
                const Text(
                  "Share Contact",
                  style: w_700,
                ),
                const Divider(
                  height: 20,
                ),
                gap(height: 20),
                FutureBuilder<void>(
                  future: loadData,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      // While loading, show a loading indicator
                      return const Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      // Handle error state
                      return Center(
                        child: Text(
                          "Error loading data: ${snapshot.error}",
                          style: w_600.copyWith(color: Colors.red),
                        ),
                      );
                    } else {
                      // Data is loaded, build the UI
                      return GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        shrinkWrap: true,
                        itemCount: userProfiles.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 18,
                                childAspectRatio: 3.5,
                                crossAxisSpacing: 20),
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              if (colorSelection(userProfiles[index]["uid"]) == AppColors.whiteColor) {
                                if(checkingOtherUserSendMeOrNot(userProfiles[index]["uid"])){
                                  Get.dialog(Center(
                                    child: Material(
                                      color: Colors.transparent,
                                      child: Container(
                                        height: Get.width - 120,
                                        width: Get.width - 40,
                                        decoration: BoxDecoration(
                                            color: AppColors.blueColor,
                                            borderRadius:
                                            BorderRadius.circular(20)),
                                        child: Column(
                                          mainAxisAlignment:
                                          MainAxisAlignment.center,
                                          crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                          children: [
                                            const Spacer(),
                                            Padding(
                                              padding: const EdgeInsets.all(20.0),
                                              child: Text(
                                                  "Sorry, ${userProfiles[index]["name"]} was assigned this lead that I sent.",
                                                style: w_600.copyWith(
                                                    fontSize: 22,
                                                    color: AppColors.whiteColor),
                                                textAlign: TextAlign.center,
                                              ),
                                            ),
                                            const Spacer(),
                                            Divider(
                                              height: 0,
                                              color: AppColors.whiteColor,
                                            ),
                                            GestureDetector(
                                              onTap:(){
                                                Get.back();
                                              },
                                              child: Container(
                                                height: 65,
                                                alignment: Alignment.center,
                                                color:Colors.transparent,
                                                child: Text("Ok",
                                                    style: w_600.copyWith(
                                                        fontSize: 22,
                                                        color: AppColors
                                                            .whiteColor)),
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ));
                                }else{
                                  Get.dialog(dialogBox(userProfiles[index]["uid"],
                                      userProfiles[index]["token"]));
                                }

                              } else if (colorSelection(userProfiles[index]["uid"]) == AppColors.greyColor) {
                                //   temporary
                                Get.dialog(Center(
                                  child: Material(
                                    color: Colors.transparent,
                                    child: Container(
                                      height: Get.width - 120,
                                      width: Get.width - 40,
                                      decoration: BoxDecoration(
                                          color: AppColors.blueColor,
                                          borderRadius:
                                              BorderRadius.circular(20)),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Spacer(),
                                          Padding(
                                            padding: const EdgeInsets.all(20.0),
                                            child: Text(
                                              "Do you really want to remove access to this person of this lead ?",
                                              style: w_600.copyWith(
                                                  fontSize: 22,
                                                  color: AppColors.whiteColor),
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                          Spacer(),
                                          Divider(
                                            height: 0,
                                            color: AppColors.whiteColor,
                                          ),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Expanded(
                                                  child: GestureDetector(
                                                    onTap:(){
                                                      deleteLead(userProfiles[index]["uid"],deleteId(userProfiles[index]["uid"]));
                                                      Get.back();
                                                      Get.back();
                                                    },
                                                    child: Container(
                                                      height: 65,
                                                      alignment: Alignment.center,
                                                      color:Colors.transparent,
                                                      child: Text("Yes",
                                                          style: w_600.copyWith(
                                                              fontSize: 22,
                                                              color: AppColors
                                                                  .whiteColor)),
                                                    ),
                                                  )),
                                              Container(
                                                height: 65,
                                                color: AppColors.whiteColor,
                                                width: 0.8,
                                              ),
                                              Expanded(
                                                  child: GestureDetector(
                                                    onTap: (){
                                                      Get.back();
                                                    },
                                                    child: Container(
                                                      height: 65,
                                                      alignment: Alignment.center,
                                                        color: Colors.transparent,
                                                        child: Text("No",
                                                            style: w_600.copyWith(
                                                                fontSize: 22,
                                                                color: AppColors
                                                                    .whiteColor))),
                                                  )),
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ));
                              } else {
                                //   permanent
                                Get.dialog(Center(
                                  child: Material(
                                    color: Colors.transparent,
                                    child: Container(
                                      height: Get.width - 120,
                                      width: Get.width - 40,
                                      decoration: BoxDecoration(
                                          color: AppColors.blueColor,
                                          borderRadius:
                                          BorderRadius.circular(20)),
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                        children: [
                                          Spacer(),
                                          Padding(
                                            padding: const EdgeInsets.all(20.0),
                                            child: Text(
                                              "Sorry , this person has permanent access",
                                              style: w_600.copyWith(
                                                  fontSize: 22,
                                                  color: AppColors.whiteColor),
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                          Spacer(),
                                          Divider(
                                            height: 0,
                                            color: AppColors.whiteColor,
                                          ),
                                          GestureDetector(
                                            onTap:(){
                                              Get.back();
                                            },
                                            child: Container(
                                              height: 65,
                                              alignment: Alignment.center,
                                              color:Colors.transparent,
                                              child: Text("Ok",
                                                  style: w_600.copyWith(
                                                      fontSize: 22,
                                                      color: AppColors
                                                          .whiteColor)),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ));

                              }
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                  color: colorSelection(
                                      userProfiles[index]["uid"]),
                                  borderRadius: BorderRadius.circular(30),
                                  border:
                                      Border.all(color: AppColors.blueColor)),
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CircleAvatar(
                                      radius: 10,
                                      child: NetworkImageWidget(
                                          imageUrl: userProfiles[index]
                                              ["image"]),
                                    ),
                                    gap(width: 5),
                                    Text(
                                      userProfiles[index]["name"],
                                      style: w_600.copyWith(
                                          color: colorSelection(
                                                      userProfiles[index]
                                                          ["uid"]) ==
                                                  AppColors.whiteColor
                                              ? AppColors.blackColor
                                              : AppColors.whiteColor),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    }
                  },
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _getUserProfiles(List<String> memberUIds) async {
    final FirebaseFirestore firestore = FirebaseFirestore.instance;

    // Clear previous lists to avoid duplicates
    userProfiles.clear();
    invalidUserList.clear();

    // Fetch user profiles for each member UID
    for (String uid in memberUIds) {
      DocumentSnapshot userDoc =
          await firestore.collection('users').doc(uid).get();
      if (userDoc.exists) {
        if (widget.myId != uid) {
          userProfiles.add({
            'uid': uid,
            'name': userDoc['name'],
            'image': userDoc['profile_url'],
            'token': userDoc['device_token'],
          });
        }
      } else {
        invalidUserList.add(uid); // Track invalid IDs
      }
    }

    // Update Firestore to remove invalid member IDs
    if (invalidUserList.isNotEmpty) {
      await _ref.doc(widget.adminId).update({
        'team_members': FieldValue.arrayRemove(invalidUserList),
      });
    }
  }

  Widget dialogBox(sendTo, fcm) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Material(
          color: Colors.transparent,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 60,
                padding: const EdgeInsets.all(15),
                decoration: const BoxDecoration(
                    color: AppColors.blueColor,
                    borderRadius: BorderRadius.only(
                        topRight: Radius.circular(20),
                        topLeft: Radius.circular(20))),
                child: Row(
                  children: [
                    const Spacer(),
                    Text(
                      "Select the right option",
                      style: w_600.copyWith(color: AppColors.whiteColor),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: const Icon(
                        Icons.close,
                        color: AppColors.whiteColor,
                      ),
                    )
                  ],
                ),
              ),
              ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: 2,
                itemBuilder: (context, index) {
                  List list = [
                    {
                      "color": AppColors.greyColor,
                      "text": "Give him temporary access"
                    },
                    {
                      "color": AppColors.blueColor,
                      "text": "Give him Permanent access"
                    },
                  ];
                  return InkWell(
                    onTap: () {
                      dataPost(
                          sendTo, index == 0 ? "temporary" : "permanent", fcm);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          color: AppColors.whiteColor,
                          borderRadius: index == 1
                              ? const BorderRadius.only(
                                  bottomLeft: Radius.circular(20),
                                  bottomRight: Radius.circular(20))
                              : null),
                      height: index == 1 ? 80 : 70,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 10,
                            backgroundColor: list[index]["color"],
                          ),
                          gap(width: 15),
                          Text(
                            list[index]["text"],
                            style: w_600,
                          )
                        ],
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return const Divider(
                    height: 0,
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }

  dataPost(String sendTo, String accessType, String token) async {
    var leadData= Get.put(CallingScreenController()).leadsDetailsModel;
    Map<String, dynamic> sendingData = {
      "send_to": sendTo,
      "send_by": widget.myId,
      "access_type": accessType
    };
    await dbRef
        .child("lead_sharing/${widget.adminId}/${widget.leadId}")
        .push()
        .set(sendingData)
        .then(
      (value) async {
        await dbRef
            .child("data_list/$sendTo/data/${widget.leadId}")
            .set(leadData.toMap());
        Get.back();
        Get.back();

        /// user send share [push notification] for sharing
        await PushNotificationServices().sendFCMMessage(
            title: "🤝 New Lead Shared! 📬",
            body:
                "🚀 ${widget.myName} has shared a Lead with you! You now have $accessType access.",
            fcm: token,
            type: 'lead_share');
        await sendMessageServer(
            uid: sendTo,
            type: MessageType().sharing(),
            title: "New Lead Shared!",
            description:
                "🚀 ${widget.myName} has shared a Lead with you! You now have $accessType access.");
      },
    ).onError(
      (error, stackTrace) {
        Message().toast("Error:-$error", error: true);
      },
    );
  }
deleteLead(user,id) async {
    await dbRef.child("data_list/$user/data/${widget.leadId}").remove();
  await dbRef.child("lead_sharing/${widget.adminId}/${widget.leadId}/$id").remove().then((value) async {

    Message().toast("deleted Successful",success: true);
  },).onError((error, stackTrace) {
    Message().toast("error:-$error",error: true);
  },);
}
  String generateRandomId() {
    var random = Random();
    int randomNumber = 1000 + random.nextInt(9000);
    return randomNumber.toString();
  }

  colorSelection(userId) {
    Color color = AppColors.whiteColor;
    for (var element in sharingList) {
      if (element["send_to"] == userId &&
          element["access_type"] == "temporary") {
        color = AppColors.greyColor;
      } else if (element["send_to"] == userId &&
          element["access_type"] == "permanent") {
        color = AppColors.blueColor;
      }
    }
    return color;
  }
 String deleteId(userid){
    for(var element in sharingList){
      if(element["send_to"]==userid){
        return element["id"];
      }
    }
    return "";
  }

  bool checkingOtherUserSendMeOrNot(userId) {
    for (var element in sharingList){
      if(element["send_by"]==userId){
        return true;
      }
    }
    return false;
  }
}
