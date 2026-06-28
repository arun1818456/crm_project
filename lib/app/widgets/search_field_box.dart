import '../../exports.dart';

class MySearchFieldBox extends StatelessWidget {
  final ValueChanged? onChange;
  final double? leftPadding;
  final double? topPadding;
  final double? rightPadding;
  final double? bottomPadding;
  const MySearchFieldBox(
      {super.key,
      this.onChange,
      this.leftPadding,
      this.topPadding,
      this.rightPadding,
      this.bottomPadding});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(leftPadding??0, topPadding??0, rightPadding??0, bottomPadding??0),
      child: TextFormField(
        onChanged: onChange,
        cursorColor: AppColors.blueColor,
        decoration: InputDecoration(
          prefixIcon: const Icon(
            Icons.search,
            size: 20,
          ),
          filled: true,
          fillColor: AppColors.fadeColor,
          hintText: "Search by name or number",
          hintStyle: w_400,
          contentPadding:
              const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(100),
            borderSide: const BorderSide(
                color: Colors.transparent), // Default border color
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(100),
            borderSide: BorderSide(
                color:
                    AppColors.fadeColor), // Change this to your desired color
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(100),
            borderSide: BorderSide(
                color:
                    AppColors.fadeColor), // Change this to your desired color
          ),
        ),
      ),
    );
  }
}
