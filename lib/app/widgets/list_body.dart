import '../../exports.dart';

class CustomListBody extends StatelessWidget {
  final bool? taskScreen;
  final String title;
  final String? subtitle;
  final String? bottomLabel;
  final String date;
  final int? count;
  final double? horizontalPadding;
  final bool? isTaskDone;
  const CustomListBody(
      {super.key,
      this.title = "",
      this.date = "2024-08-24 12:34:07.606537",
      this.count,
      this.subtitle,
      this.horizontalPadding,
      this.taskScreen, this.bottomLabel, this.isTaskDone});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding ?? 16),
      color: Colors.transparent,
      child: Row(
        // crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Checkbox(
          //     value: true,
          //     onChanged:(v){}),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 5),
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              color:isTaskDone==true?AppColors.blueColor.withOpacity(.2): AppColors.fadeColor,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Center(
              child:taskScreen==true?Icon(Icons.check,color:isTaskDone==true?AppColors.blueColor: AppColors.greyColor,size: 30,): Text(
                title[0].toUpperCase(),
                style: w_700.copyWith(color: AppColors.blueColor),
              ),
            ),
          ),
          gap(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: w_600,
                  overflow: TextOverflow.ellipsis,
                ),
                if (subtitle != null)
                  RichText(text: TextSpan(
                    text: "Time:- ",
                    style: w_500,
                    children: [
                      TextSpan(
                        text: subtitle,
                        style: w_500.copyWith(color: AppColors.blueColor)
                      )
                    ]
                  ),

                  )
              ],
            ),
          ),
          // const Spacer(),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                taskScreen==true?"Today":
                count != null ? "$count" : dateConverter(date),
                style: w_500,
              ),
              if(bottomLabel!=null)
              Text(
                bottomLabel!,
                style: w_500.copyWith(color: AppColors.blueColor),
              ),
            ],
          )
        ],
      ),
    );
  }

  String dateConverter(String date) {
    var finalDate = "";
    DateTime parsedDate = DateTime.parse(date);

    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);
    DateTime yesterday = today.subtract(const Duration(days: 1));

    if (parsedDate.isAfter(today)) {
      String hour = parsedDate.hour > 12
          ? (parsedDate.hour - 12).toString()
          : parsedDate.hour.toString();
      String minute = parsedDate.minute.toString().padLeft(2, '0');
      String period = parsedDate.hour >= 12 ? "PM" : "AM";
      finalDate = "$hour:$minute $period";
    } else if (parsedDate.isAfter(yesterday)) {
      // Print "Yesterday" if the date is yesterday
      finalDate = "Yesterday";
    } else {
      // Print the date only if it's not today or yesterday
      String dateOnly =
          "${parsedDate.day.toString().padLeft(2, '0')}/${parsedDate.month.toString().padLeft(2, '0')}/${parsedDate.year}";
      finalDate = dateOnly;
    }
    return finalDate;
  }
}
