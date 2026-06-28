import '../../exports.dart';

class ResponseBoxWidget extends StatelessWidget {
  final Color? color;
  final String? title;
  final String? createAt;
  final String? response;
  final String? followUpDate;
  final String? followUpTime;
  final String? type;
  final String? taskName;
  final String? textOfTasks;
  const ResponseBoxWidget(
      {super.key,
      this.color,
      this.title,
      this.createAt,
      this.followUpDate,
      this.followUpTime,
      this.response,
      this.type,
      this.taskName, this.textOfTasks});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      width: Get.width,
      decoration: BoxDecoration(
        color: color ?? AppColors.greyColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title ?? "No Title",
                style:
                    w_600.copyWith(fontSize: 22, color: AppColors.whiteColor),
              ),
              if (type == "done_task" || type == "miss_task")
                Text(
                  "~${taskName?.split(" ")[2]}",
                  style:
                      w_600.copyWith(fontSize: 15, color: AppColors.whiteColor),
                ),
            ],
          ),
          Divider(
            color: AppColors.greyColor,
            height: 3,
          ),
          gap(height: 10),
          if (type != "done_task" && type != "miss_task")
            RichText(
                text: TextSpan(children: [
              TextSpan(
                  text: "Date of this call:   ",
                  style: w_500.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.whiteColor)),
              TextSpan(
                  text: dateConverter(createAt ?? DateTime.now().toString()),
                  style: w_400.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w300,
                      color: AppColors.whiteColor))
            ])),
          gap(height: 5),
          if(followUpDate!="")
          RichText(
              text: TextSpan(children: [
            TextSpan(
                text: type == "miss_task"
                    ? "Date of this missed task : \n"
                    : type == "done_task"
                        ? "Task Completion date :"
                        : "Follow-up date:   ",
                style: w_700.copyWith(
                        fontSize: 16, color: AppColors.whiteColor)),
            TextSpan(
                text: type == "done_task"?"\n${convertTimestamp(createAt??"${DateTime.now()}")}"
                    : "$followUpDate, ${convertTime(followUpTime ?? "00:00")}",
                // text: dateConverter(followUpDate??DateTime.now().toString()),
                style:
                    w_700.copyWith(fontSize: 15, color: AppColors.whiteColor))
          ])),
          gap(height: 20),
          if (response != "")
            RichText(
                text: TextSpan(children: [
              TextSpan(
                  text: "Response:   \n",
                  style: w_600.copyWith(
                      fontSize: 20, color: AppColors.whiteColor)),
              TextSpan(
                  text: response ?? "",
                  // text: dateConverter(followUpDate??DateTime.now().toString()),
                  style: w_400.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w300,
                      color: AppColors.whiteColor))
            ]))
        ],
      ),
    );
  }
  String convertTimestamp(String timestamp) {
    final parts = timestamp.split('T');
    final date = parts[0].split('-').reversed.join('/');
    final timeParts = parts[1].split(':');
    int hour = int.parse(timeParts[0]);
    final minute = timeParts[1];

    final period = hour >= 12 ? 'PM' : 'AM';
    hour = hour % 12 == 0 ? 12 : hour % 12;

    return '$date, ${hour.toString().padLeft(2, '0')}:$minute $period';
  }
  dateConverter(String input) {
    // Split the date and time
    String datePart = input.split('T')[0]; // '2024-09-28'
    String timePart = input.split('T')[1].split('.')[0]; // '14:05:58'

    // Extract year, month, and day
    List<String> dateComponents = datePart.split('-');
    String year = dateComponents[0];
    String month = dateComponents[1];
    String day = dateComponents[2];

    // Convert time to 12-hour format
    List<String> timeComponents = timePart.split(':');
    int hour = int.parse(timeComponents[0]);
    String minute = timeComponents[1];
    String period = hour >= 12 ? 'PM' : 'AM';

    // Convert hour from 24-hour to 12-hour format
    hour = hour % 12;
    if (hour == 0) hour = 12; // Adjust for 12 AM/PM

    // Format the final output
    return '$day/$month/$year, ${hour.toString().padLeft(2, '0')}:$minute $period';
  }

  String convertTime(String timeStr) {
    if(timeStr!=""){
      // Split the string into hours and minutes
      List<String> parts = timeStr.split(':');
      int hours = int.parse(parts[0]);
      int minutes = int.parse(parts[1]);

      // Determine AM/PM and convert hours
      String period;
      if (hours >= 12) {
        period = 'PM';
        if (hours > 12) {
          hours -= 12;
        }
      } else {
        period = 'AM';
        if (hours == 0) {
          hours = 12; // Midnight case
        }
      }

      // Format hours and minutes
      String formattedTime =
          '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')} $period';
      return formattedTime;
    }
    return "";
  }
}
