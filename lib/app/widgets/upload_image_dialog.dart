


import '../../exports.dart';

class ImageUploadDialogDesign extends StatefulWidget {
  final Function() galleyTap;
  final Function() cameraTap;
  const ImageUploadDialogDesign({super.key, required this.galleyTap, required this.cameraTap});

  @override
  State<ImageUploadDialogDesign> createState() => _ImageUploadDialogDesignState();
}

class _ImageUploadDialogDesignState extends State<ImageUploadDialogDesign> {
  @override
  Widget build(BuildContext context) {
    return  Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: Get.width - 32,
          decoration: const BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Material(
              color: AppColors.whiteColor,
              child: Column(
                children: [
                  const Text(
                    "Add Image",
                    textAlign: TextAlign.center,
                    style: w_700,
                  ),
                  gap(height: 25),
                  CustomButton(
                    bottomPadding: 20,
                    border: true,
                    onPressed: widget.galleyTap,
                    text: "Gallery",
                  ),
                  CustomButton(
                    border: true,
                    onPressed: widget.cameraTap,
                    text: "Camera",
                  ),
                  gap(height: 10),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
