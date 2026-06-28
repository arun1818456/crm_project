import '../../exports.dart';
class CustomButton extends StatelessWidget {
 final Function() onPressed;
 final String text;
 final bool? border;
 final double? topPadding;
 final double? width;
 final double? bottomPadding;
 final double? leftPadding;
 final double? rightPadding;
 final double? buttonHeight;
 final Color ? color;
 final Color ? textColor;
 final Color ? borderColor;
 final Widget? buttonCenter;
  const CustomButton(
      {super.key,
      required this.onPressed,
      required this.text,
      this.border,
      this.bottomPadding,
      this.leftPadding,
      this.rightPadding,
      this.topPadding,
        this.color,
        this.width,
        this.textColor,this.buttonCenter,
      this.buttonHeight, this.borderColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.zero,
      height: buttonHeight ?? 48,
      margin: EdgeInsets.only(
          top: topPadding ?? 0,
          bottom: bottomPadding ?? 0,
          left: leftPadding ?? 0,
          right: rightPadding ?? 0),
      width:width?? Get.width,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color??AppColors.whiteColor, // Background color

          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(50), // Adjust the radius as needed
            side: border == true
                ?  BorderSide(
                    color:borderColor?? AppColors.blackColor,
                    width: 2,
                  )
                : BorderSide.none,
          ),
          elevation: 5, // Elevation for shadow effect
          // padding: const EdgeInsets.symmetric(
          //     horizontal: 20, vertical: 15), // Padding inside the button
        ),
        child:buttonCenter?? Text(
          text,
          style: w_600.copyWith(color: textColor??AppColors.blackColor,fontSize: 16),
        ),
      ),
    );
  }
}
