import 'package:firebase_database/firebase_database.dart';

import '../../../../../exports.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: ReportController(),
      builder: (controller) {
        return Scaffold(
          body: body(controller),
        );
      },
    );
  }

  Widget body(ReportController controller) {
    return  StreamBuilder<DatabaseEvent>(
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
          Map<dynamic, dynamic> data = snapshot.data!.snapshot.value as Map<dynamic, dynamic>;
          List<Map<String, dynamic>> dateWiseListData = [];

          data.forEach((key, value) {
            Map<String, dynamic> item = Map<String, dynamic>.from(value);
            item['id'] = key;
            dateWiseListData.add(item);
          });
          print("dateWiseListData :--- $dateWiseListData");
          print("controller.selectedFilter :--- ${controller.selectedFilter}");
          /////// Filter Handling Based on Selected Filter ////////

          DateTime now = DateTime.now();
          DateTime startDate = now;  // Initialize startDate with a default value (today)
          DateTime endDate = now;    // Similarly, initialize endDate with today's date as default

          // Print initial values (before condition check)
          print("Initial startDate: $startDate");
          print("Initial endDate: $endDate");
          if (controller.selectedFilter == "Today") {
            startDate = DateTime(now.year, now.month, now.day);  // Start of today
            endDate = startDate.add(const Duration(days: 1));   // Next day (start of tomorrow)
          }
           // Print the filtered dates after applying the selected filter
          else if (controller.selectedFilter == "Yesterday") {
            startDate = DateTime(now.year, now.month, now.day).subtract(const Duration(days: 1));
            endDate = startDate.add(const Duration(days: 1)); // Next day (to keep the same format)

          }
          else if (controller.selectedFilter == "Last Seven Days") {
            print("calling");
            startDate = DateTime(now.year, now.month, now.day).subtract(const Duration(days: 7));
            endDate = DateTime(now.year, now.month, now.day).add(Duration(days: 1));

          }else if (controller.selectedFilter=="Last Month"){
            startDate = DateTime(now.year, now.month, now.day).subtract(const Duration(days: 30));
            endDate = DateTime(now.year, now.month, now.day).add(const Duration(days: 1));
          }
          print("Filtered startDate: ,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,$startDate");
          print("Filtered endDate: ,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,,$endDate");
          // else if (controller.selectedFilter == "Last 6 Months") {
          //   startDate = DateTime(now.year, now.month - 6, now.day);
          //   endDate = now;
          // }

          // Filter data based on date range
          List<Map<String, dynamic>> filteredData = dateWiseListData.where((element) {
            DateTime recordDate = DateTime.parse(element['id']);
            print("recordDate :--- $recordDate");
            if(controller.selectedFilter == "Today"){
              return recordDate==startDate;
            } else if(controller.selectedFilter == "Yesterday"){
              return recordDate==startDate;
            }else if(controller.selectedFilter == "Last Seven Days"){
              return recordDate.isAfter(startDate) && recordDate.isBefore(endDate);
            }else if(controller.selectedFilter == "Last Month"){
              return recordDate.isAfter(startDate) && recordDate.isBefore(endDate);
            }
            return recordDate.isAfter(startDate) && recordDate.isBefore(endDate);
          }).toList();
            print(filteredData);
          // /////// Set Counts Based on Filtered Data ///////
          if (filteredData.isNotEmpty) {
            Map<String, dynamic> cumulativeCounts = {
              'total_calls': 0,
              'on_trial': 0,
              'missed_task': 0,
              'task_scheduled': 0,
              'done_task': 0,
              'conversion': 0,
            };
            if(controller.selectedFilter == "Last Seven Days"){
              for (var item in filteredData) {
                cumulativeCounts['total_calls'] = cumulativeCounts['total_calls']! + item['total_calls'];
                cumulativeCounts['on_trial'] = cumulativeCounts['on_trial']! + item['on_trial'];
                cumulativeCounts['missed_task'] = cumulativeCounts['missed_task']! + item['missed_task'];
                cumulativeCounts['task_scheduled'] = cumulativeCounts['task_scheduled']! + item['task_scheduled'];
                cumulativeCounts['done_task'] = cumulativeCounts['done_task']! + item['done_task'];
                cumulativeCounts['conversion'] = cumulativeCounts['conversion']! + item['conversion'];
              }
              filteredData.clear();
              filteredData.add(cumulativeCounts);
            }

            var selectedItem = filteredData.first; // Assuming you want to show the first matching record
            controller.counts[0] = selectedItem["total_calls"];
            controller.counts[1] = selectedItem["task_scheduled"];
            controller.counts[2] = selectedItem["done_task"];
            controller.counts[3] = selectedItem["missed_task"];
            controller.counts[4] = selectedItem["on_trial"];
            controller.counts[5] = selectedItem["conversion"];
            controller.dataMap["Total Calls"   ]=double.parse("${selectedItem["total_calls"]}");
            controller.dataMap["Task Scheduled"]=double.parse("${selectedItem["task_scheduled"]}");
            controller.dataMap["Done Tasks"    ]=double.parse("${selectedItem["done_task"]}");
            controller.dataMap["Missed Tasks"  ]=double.parse("${selectedItem["missed_task"]}");
            controller.dataMap["On Trial"      ]=double.parse("${selectedItem["on_trial"]}");
            controller.dataMap["Conversion"    ]=double.parse("${selectedItem["conversion"]}");
          }else{
            controller.counts[0] = 0;
            controller.counts[1] = 0;
            controller.counts[2] =0;
            controller.counts[3] = 0;
            controller.counts[4] = 0;
            controller.counts[5] = 0;
          }

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                gap(height: 30),
                const Align(
                  alignment: Alignment.bottomRight,
                  child: FilterMenuButton(),
                ),
                Align(
                    alignment: Alignment.bottomRight,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: Text(
                        controller.selectedFilter,
                        style: w_400.copyWith(color: AppColors.blueColor),
                      ),
                    )),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Text(
                    "Data \nInsights",
                    style: w_600.copyWith(fontSize: 30, color: AppColors.blueColor),
                  ),
                ),
                ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: controller.reportList.length,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    var data = controller.reportList;
                    return Column(
                      children: [
                        MyFolderTextWidget(
                          title: data[index],
                          onTap: () {
                            if(index == 0) {
                              Get.toNamed(AppRoutes.totalCallScreen);
                            } else if(index == 1) {
                              Get.toNamed(AppRoutes.taskScheduled);
                            } else if(index == 2) {
                              Get.toNamed(AppRoutes.doneTask);
                            } else if(index == 3) {
                              Get.toNamed(AppRoutes.missedTasks);
                            }
                          },
                          count: controller.counts[index].toString(),
                        ),
                        const Divider(height: 0),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 30),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Text(
                    "Sale Cycle Length",
                    style: w_500.copyWith(fontSize: 16),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Text(
                    "Win Rate",
                    style: w_500.copyWith(fontSize: 16),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Text(
                    "Loss Rate",
                    style: w_500.copyWith(fontSize: 16),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Text(
                    "My Conversion Rate",
                    style: w_500.copyWith(fontSize: 16),
                  ),
                ),
                PieChart(
                  dataMap: controller.dataMap,
                  animationDuration: const Duration(seconds: 2),
                  chartLegendSpacing: 32,
                  chartRadius: MediaQuery.of(context).size.width / 3.2,
                  colorList: controller.colorList,
                  initialAngleInDegree: 0,
                  chartType: ChartType.disc,
                  ringStrokeWidth: 32,
                  legendOptions: const LegendOptions(
                    showLegendsInRow: false,
                    legendPosition: LegendPosition.right,
                    showLegends: true,
                    legendTextStyle: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  chartValuesOptions: const ChartValuesOptions(
                    showChartValueBackground: true,
                    showChartValues: true,
                    showChartValuesInPercentage: false,
                    showChartValuesOutside: false,
                    decimalPlaces: 1,
                  ),
                ),
              ],
            ),
          );
        } else {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              PieChart(
                dataMap: controller.dataMap,
                animationDuration: const Duration(seconds: 2),
                chartLegendSpacing: 32,
                chartRadius: MediaQuery.of(context).size.width / 3.2,
                colorList: controller.colorList,
                initialAngleInDegree: 0,
                chartType: ChartType.disc,
                ringStrokeWidth: 32,
                legendOptions: const LegendOptions(
                  showLegendsInRow: false,
                  legendPosition: LegendPosition.right,
                  showLegends: true,
                  legendTextStyle: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                chartValuesOptions: const ChartValuesOptions(
                  showChartValueBackground: true,
                  showChartValues: true,
                  showChartValuesInPercentage: false,
                  showChartValuesOutside: false,
                  decimalPlaces: 1,
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(top: 100),
                child: Center(child: Text('No Details Found')),
              ),
            ],
          );
        }
      },
    );
    ;
  }
}

class FilterMenuButton extends StatelessWidget {
  const FilterMenuButton({super.key,});

  @override
  Widget build(BuildContext context) {
          var controller = Get.put(ReportController());
    return PopupMenuButton<String>(
      onSelected: (String value) {
        if(value=="Custom") {

        }else{
          controller.selectedFilter=value;
          controller.update();
        }
      },
      itemBuilder: (BuildContext context) {
        return [
          const PopupMenuItem<String>(
            value: 'Today',
            child: Text('Today'),
          ),
          const PopupMenuItem<String>(
            value: 'Yesterday',
            child: Text('Yesterday'),
          ),
          const PopupMenuItem<String>(
            value: 'Last Seven Days',
            child: Text('Last Seven Days'),
          ),
          const PopupMenuItem<String>(
            value: 'Last Month',
            child: Text('Last Month'),
          ),
          const PopupMenuItem<String>(
            value: 'Last 6 Month',
            child: Text('Last 6 Month'),
          ), const PopupMenuItem<String>(
            value: 'Custom',
            child: Text('Custom'),
          ),
        ];
      },
      child:Container(
          margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 18),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          height: 30,
          width: Get.width / 3,
          decoration: BoxDecoration(
              color: AppColors.fadeColor,
              borderRadius: BorderRadius.circular(50)),
          child: const Row(
            children: [
              Text("Select Date"),
              SizedBox(
                width: 5,
              ),
              Image(
                image: AssetImage(filterIcon),
                height: 15,
                width: 15,
              )
            ],
          )) ,
    );
  }
}