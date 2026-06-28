import '../../exports.dart';

class SubscriptionDetailWidget extends StatefulWidget {
  final String? singleTitleText;
  final Widget? widgetTitle;
  final List? dataList;
  const SubscriptionDetailWidget(
      {super.key, this.singleTitleText, this.widgetTitle, this.dataList});

  @override
  State<SubscriptionDetailWidget> createState() =>
      _SubscriptionDetailWidgetState();
}

class _SubscriptionDetailWidgetState extends State<SubscriptionDetailWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
            height: 60,
            margin: const EdgeInsets.fromLTRB(16, 30, 16, 0),
            width: Get.width,
            decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20)),
                color: AppColors.greyColor.withOpacity(.7)),
            child: Center(
              child: widget.singleTitleText != null
                  ? Text(
                      "${widget.singleTitleText}",
                      style: w_700.copyWith(
                          fontSize: 30, color: AppColors.blueColor),
                    )
                  : widget.widgetTitle,
            )),
        Container(
          margin: const EdgeInsets.only(bottom: 10, left: 16, right: 16),
          padding: const EdgeInsets.all(16),
          width: Get.width,
          decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20)),
              color: AppColors.fadeColor),
          child: ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            itemCount: widget.dataList?.length,
            itemBuilder: (context, index) {
              var data = widget.dataList?[index];
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    circularCheckIcon,
                    height: 25,
                    width: 25,
                  ),
                  gap(
                    width: 5,
                  ),
                  Expanded(
                      child: Text(data,
                          style: w_400.copyWith(
                            fontSize: 16,
                          ))),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
