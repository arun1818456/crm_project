import '../../exports.dart';

class CustomCircularButton extends StatelessWidget {
  final VoidCallback? onTap;
  final IconData? icon;
  final String? imagePath;
  final Widget? row;
  final double? width;
  const CustomCircularButton(
      {super.key, this.onTap, this.icon, this.imagePath, this.row, this.width});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ??
          () {
            Get.back();
          },
      child: Container(
        height: 36,width:width?? 36,
          constraints:
          const BoxConstraints(),
        padding:imagePath!=null? const EdgeInsets.all(8):null,
        margin: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: AppColors.fadeColor),
        child:row ?? (imagePath == null
            ? Center(
                child: Icon(
                icon ?? Icons.arrow_back_ios_new_rounded,
                size: 22,
              ))
            : Image.asset(imagePath!,)),
      ),
    );
  }
}
