import 'package:firebase_database/firebase_database.dart';
import '../../../../../exports.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({
    super.key,
  });

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  String? userId = Get.put(HomeController().user?.uid);
  DatabaseReference dbRef = FirebaseDatabase.instance.ref();
  late Stream<DatabaseEvent> dataStream;
  @override
  void initState() {
    super.initState();
    dataStream =
        dbRef.child("notifications/$userId/data").onValue.asBroadcastStream();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: const CustomCircularButton(),
          title:  Text("Notification Screen",style: w_700.copyWith(fontSize: 20)),
          actions: [
            IconButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: const Text('Delete All Notifications'),
                      content: const Text(
                          'Are you sure you want to delete all notifications? This action cannot be undone.'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () {
                            dbRef.child("notifications/$userId/data/").remove();
                            Navigator.of(context).pop();
                          },
                          child: const Text('OK'),
                        ),
                      ],
                    );
                  },
                );
              },
              icon: const Icon(Icons.delete_forever),
            ),
          ],
        ),
        body: StreamBuilder<DatabaseEvent>(
          stream: dataStream,
          builder: (context, snapshot) {
            // Check for loading state
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            // Check for error
            else if (snapshot.hasError) {
              return const Center(child: Text('Error loading data'));
            }

            // Check if data is available
            else if (snapshot.hasData &&
                snapshot.data!.snapshot.value != null) {
              // Parse the data
              Map<dynamic, dynamic> data =
                  snapshot.data!.snapshot.value as Map<dynamic, dynamic>;
              List<Map<String, dynamic>> notificationsList = [];

              // Temporary list for storing items with IDs
              List<Map<String, dynamic>> tempList = [];
              data.forEach((key, value) {
                Map<String, dynamic> item = Map<String, dynamic>.from(value);
                item['id'] = key; // Add the entry ID to the item
                tempList.add(item);
              });

              notificationsList = tempList;

              // Check if the list is empty
              if (notificationsList.isEmpty) {
                return const Center(child: Text('No Message Found'));
              }

              // Get current date
              DateTime now = DateTime.now();

              // Loop through the notifications and delete old ones
              for (var notification in notificationsList) {
                DateTime createdAt =
                    DateTime.parse(notification['create_at'] as String);
                if (now.difference(createdAt).inDays > 5) {
                  // Remove from Firebase
                  dbRef
                      .child("notifications/$userId/data/${notification['id']}")
                      .remove();
                }
              }
              // Sort the notifications based on the creation timestamp
              notificationsList.sort((a, b) {
                DateTime dateA = DateTime.parse(a['create_at'] as String);
                DateTime dateB = DateTime.parse(b['create_at'] as String);
                return dateB.compareTo(dateA); // Sort in descending order
              });

              return ListView.separated(
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  var notification = notificationsList[index];
                  return GestureDetector(
                    onTap: () {
                      if (notification['read'] == false) {
                        dbRef
                            .child(
                                "notifications/$userId/data/${notification['id']}")
                            .update({"read": true});
                      }
                    },
                    child: Dismissible(
                      key: ValueKey(notification["id"]),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: const Icon(
                          Icons.delete,
                          color: Colors.white,
                        ),
                      ),
                      onDismissed: (direction) {
                        var removedNotification = notificationsList[index];
                        dbRef
                            .child(
                                "notifications/$userId/data/${notification['id']}")
                            .remove();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            duration: const Duration(seconds: 2),
                            content: const Text('Notification deleted'),
                            action: SnackBarAction(
                              label: 'UNDO',
                              onPressed: () {
                                dbRef
                                    .child(
                                        "notifications/$userId/data/${notification['id']}")
                                    .update(removedNotification);
                              },
                            ),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 5),
                        child: Row(
                          children: [
                            Image.asset(
                              notification['message_type'] == "today_task"
                                  ? notificationBellIcon
                                  : notification['message_type'] ==
                                          "missed_meeting"
                                      ? missedMeetingIcon
                                      : notification['message_type'] ==
                                              "plan_expire"
                                          ? paymentNotificationIcon
                                          : notification['message_type'] ==
                                  "congratulation"?congratulationsIcon: alertNotificationIcon,
                              height: 30,
                              width: 30,
                            ),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.7,
                                  child: Text(
                                    notification['title'] ?? 'No Title',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      color: Colors.blue,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.7,
                                  child: Text(notification['description'] ??
                                      'No Description'),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  formatTimestamp(notification['create_at']),
                                  style: const TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                            const Spacer(),
                            if (notification['read'] == false)
                              const Icon(
                                Icons.circle_notifications,
                                color: Colors.lightGreen,
                              )
                          ],
                        ),
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return const Divider();
                },
                itemCount: notificationsList.length,
              );
            } else {
              return const Center(child: Text('No Message Found'));
            }
          },
        ));
  }

  String formatTimestamp(String timestamp) {
    DateTime messageTime =
        DateTime.parse(timestamp); // Assuming ISO 8601 format
    DateTime now = DateTime.now();

    // Check if the message is from today
    if (messageTime.year == now.year &&
        messageTime.month == now.month &&
        messageTime.day == now.day) {
      // Check if the message time is the same as the current time
      if (now.difference(messageTime).inMinutes < 1) {
        return "Now";
      } else {
        return "${messageTime.hour % 12 == 0 ? 12 : messageTime.hour % 12}:${messageTime.minute.toString().padLeft(2, '0')} ${messageTime.hour >= 12 ? 'PM' : 'AM'}";
      }
    }
    // Check if the message is from yesterday
    else if (messageTime.year == now.year &&
        messageTime.month == now.month &&
        messageTime.day == now.day - 1) {
      return "Yesterday";
    }
    // Return the formatted date for any other date
    else {
      return "${messageTime.year}-${messageTime.month.toString().padLeft(2, '0')}-${messageTime.day.toString().padLeft(2, '0')}";
    }
  }
}
//ListTile(
//                             leading: Container(
//                               width: 40, // Define a fixed width
//                               height: 40, // Define a fixed height
//                               decoration: BoxDecoration(
//                                 color: Colors.grey,
//                                 borderRadius: BorderRadius.circular(100),
//                               ),
//                               child: Center(
//                                 child: Icon(
//                                     notification['message_type'] == "today_task"
//                                         ? Icons.task
//                                         : Icons.meeting_room),
//                               ),
//                             ),
//                             title:
//                             subtitle:
//                             trailing:
//                                Text(notification['read'] ? 'Read' : 'Unread'),
//                           );
