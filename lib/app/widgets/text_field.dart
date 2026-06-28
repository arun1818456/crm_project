import '../../exports.dart';

class MyTextFieldForm extends StatefulWidget {
  final TextCapitalization? textCapitalization;
  final String hintText;
  final String? headerText;
  final TextEditingController? tfController;
  final Function? validator2;
  final IconButton? postfix;
  final List<TextInputFormatter>? filterPattern;
  final TextInputType? keyboardType;
  final bool isPass;
  final bool? readOnly;
  final int? maxLines;
  final int? minLines;
  final IconData? kImage;
  final double? topPadding;
  final double? containerHeight;
  final double? bottomPadding;
  final double? horizontalPadding;
  final double? rightPadding;
  final double? leftPadding;
  final String? initialValue;
  final TextAlign? textAlign;
  final Function? onChange;
  final FocusNode? focusNode;
  final void Function()? onTap;
  final Function? onFieldSubmitted;
  const MyTextFieldForm({
    super.key,
    this.textCapitalization,
    required this.hintText,
    this.tfController,
    this.focusNode,
    this.postfix,
    this.onTap,
    this.validator2,
    this.keyboardType,
    this.isPass = false,
    this.minLines,
    this.maxLines,
    this.containerHeight,
    this.kImage,
    this.initialValue,
    this.readOnly,
    this.onChange,
    this.filterPattern,
    this.onFieldSubmitted,
    this.topPadding,
    this.bottomPadding,
    this.horizontalPadding,
    this.rightPadding,
    this.leftPadding,
    this.textAlign, this.headerText,
  });

  @override
  State<MyTextFieldForm> createState() => _MyTextFieldFormState();
}

class _MyTextFieldFormState extends State<MyTextFieldForm> {
  bool showPass = true;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if( widget.headerText!=null)
        Text("   ${widget.headerText}",style: w_600,),
        SizedBox(height: widget.headerText!=null?5:0,),
        Container(
          height: widget.containerHeight ?? 51,
          decoration: BoxDecoration(
            color: AppColors.greyColor,
            borderRadius: BorderRadius.circular(50),
          ),
          margin: EdgeInsets.only(
              top: widget.topPadding ?? 0,
              bottom: widget.bottomPadding ?? 0,
              left: widget.leftPadding ?? widget.horizontalPadding ?? 0,
              right: widget.rightPadding ?? widget.horizontalPadding ?? 0),
          child: TextFormField(
            focusNode: widget.focusNode,
            textInputAction: TextInputAction.done,
            textCapitalization:
                widget.textCapitalization ?? TextCapitalization.none,
            cursorColor: Colors.black,
            cursorHeight: 18,
            cursorWidth: 1.5,
            onTap: widget.onTap,
            controller: widget.tfController,
            initialValue: widget.initialValue,
            readOnly: widget.readOnly == null ? false : widget.readOnly!,
            keyboardType: widget.keyboardType,
            inputFormatters: widget.filterPattern,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            obscureText: widget.isPass == true ? showPass : false,
            maxLines: widget.maxLines ?? 1,
            minLines: widget.minLines ?? 1,
            validator: (value) {
              if (widget.validator2 != null) {
                return widget.validator2!(value);
              }
              return null;
            },
            onChanged: (string) {
              ScaffoldMessenger.of(context).removeCurrentSnackBar();
              if (widget.onChange != null) {
                widget.onChange!(string);
              }
            },
            onFieldSubmitted: (string) {
              ScaffoldMessenger.of(context).removeCurrentSnackBar();
              if (widget.onFieldSubmitted != null) {
                widget.onFieldSubmitted!(string);
              }
            },
            style: w_500.copyWith(fontSize: 18),
            textAlign: widget.textAlign ?? TextAlign.start,
            decoration: InputDecoration(
              border: InputBorder.none,
              focusedBorder: InputBorder.none,
              enabledBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              disabledBorder: InputBorder.none, // fillColor: AppColors.appColor,
              prefixIcon: widget.kImage != null
                  ? Container(
                      padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
                      child: Icon(widget.kImage),
                    )
                  : null,

              contentPadding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
              hintText: widget.hintText,
              hintStyle: TextStyle(
                fontFamily: "Proximanova",
                color: AppColors.blackColor.withOpacity(0.4),
                fontSize: 16,
                fontWeight: FontWeight.w400,
                letterSpacing: .5,
              ),
              suffixIcon: widget.isPass == true
                  ? IconButton(
                      // padding:const EdgeInsets.symmetric(vertical: 18.5,horizontal: 17),
                      onPressed: () {
                        setState(() {
                          showPass = !showPass;
                        });
                      },
                      icon: !showPass
                          ? Image.asset(
                              "assets/icons/open_eye.png",
                              height: 25,
                              width: 25,
                            )
                          : Image.asset(
                              "assets/icons/close_eye.png",
                              height: 25,
                              width: 25,
                            ),
                      color: AppColors.blueColor,
                    )
                  : widget.postfix,
            ),
          ),
        ),
      ],
    );
  }
}
