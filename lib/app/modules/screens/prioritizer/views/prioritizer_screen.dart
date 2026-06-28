import '../../../../../exports.dart';

class PrioritizerScreen extends StatefulWidget {
  const PrioritizerScreen({super.key});

  @override
  State<PrioritizerScreen> createState() => _PrioritizerScreenState();
}

class _PrioritizerScreenState extends State<PrioritizerScreen> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: PrioritizerController(),
      builder: (controller) {
        return Scaffold(
          body: body(controller),
        );
      },
    );
  }

  Widget body(PrioritizerController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        gap(height: 55),
        Container(
            padding: const EdgeInsets.all(20),
            height: Get.width / 2 - 70,
            width: Get.width / 2 - 70,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: AppColors.fadeColor),
            child: Image.asset(
              mindIcon,
            )),
        Text(
          "Prioritizer",
          style: w_500.copyWith(fontSize: 30),
        ),
        Text(
          "Productivity Center",
          style: w_500.copyWith(fontSize: 20),
        ),
        gap(height: 40),
        Text(
          "Start Calling",
          style: w_500.copyWith(fontSize: 20),
        ),
        GestureDetector(
          onTap: (){
           controller.onTapGoButton();
          },
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 10),
            height: 40,
            width: 150,
            decoration: BoxDecoration(
                color: AppColors.blueColor,
                borderRadius: BorderRadius.circular(50)),
            child: Center(
                child: Text(
              "Go",
              style: w_700.copyWith(color: AppColors.whiteColor),
            )),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(15),
          margin: const EdgeInsets.symmetric(horizontal: 20),
          width: Get.width,
          decoration: BoxDecoration(
            color: AppColors.fadeColor,
          ),
          child: Text(
            "It stops 30 minutes before a meeting & lets you know to get ready. \n Automatically gives you the right leads if you prefer not to use your brain",
            style: w_400.copyWith(fontSize: 18),
          ),
        )
      ],
    );
  }
}
