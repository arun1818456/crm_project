import 'package:firebase_database/firebase_database.dart';

import '../../../../../exports.dart';
class PrioritizerController extends GetxController {
  final DatabaseReference dbRef = FirebaseDatabase.instance.ref();
  User? user = FirebaseAuth.instance.currentUser;
  List<Map<String, dynamic>> leadsList = [];
  List<Map<String, dynamic>> callableListForFirstCondition = [];

  // Called when the user taps the "Go" button
  onTapGoButton() async {
    leadsList.clear();
    callableListForFirstCondition.clear();
    var responseSnapshot = await dbRef.child("data_list/${user?.uid}/data").once();
    if (responseSnapshot.snapshot.value != null) {
      var data = responseSnapshot.snapshot.value as Map<dynamic, dynamic>;
      data.forEach((key, value) {
        Map<String, dynamic> item = Map<String, dynamic>.from(value);
        item['id'] = key;
        leadsList.add(item);
      });
    }

    firstCondition();  // Call the function that processes the leads list
  }

  // Processes each lead and checks the first condition

  firstCondition() async {
    for (var element in leadsList) {
      print("Checking phone number: ${element["phone_number"]}");

      // Fetch lead response data from the database using the phone number
      var responseSnapshot = await dbRef.child("lead_response/${user?.uid}/${element["phone_number"].split(".")[0]}/").once();

      if (responseSnapshot.snapshot.value != null) {
        var responseData = responseSnapshot.snapshot.value as Map<dynamic, dynamic>;
        List<Map<String, dynamic>> temp = [];

        // Loop through the response and prepare the temp list
        responseData.forEach((key, value) {
          Map<String, dynamic> item = Map<String, dynamic>.from(value);
          item['id'] = key;
          temp.add(item);
        });

        // Check the first item in the temp list to see if the meeting is marked as "Task Done"
        if (temp.isNotEmpty && temp[0]["title"] == "Task Done") {
          // Parse the timestamp of the task (ensure it's in the right format)
          print("///////////////////${temp[0]}");
          String timestampString = temp[0]["create_at"];  // Adjust the key as needed
          DateTime taskDate = DateTime.parse(timestampString); // Assuming it's in a parsable format

          // Get the current date and calculate the date 3 days ago
          DateTime currentDate = DateTime.now();
          DateTime threeDaysAgo = currentDate.subtract(Duration(days: 3));

          // Check if the task was created in the last 3 days
          if (taskDate.isAfter(threeDaysAgo)) {
            // If the condition is met, add the lead to callableListForFirstCondition
            callableListForFirstCondition.add(element);
            print("Added to callable list: ${element["phone_number"]}");
          }
        }
      }
    }

    // Optionally, print out the list after the loop for debugging
    print("Callable list: $callableListForFirstCondition");
    print("Callable list length: ${callableListForFirstCondition.length}");
  }
}
