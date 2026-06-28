import '../../exports.dart';

class LoadingPage extends StatefulWidget {
  final Widget child;
  final bool loading;
  const LoadingPage({super.key, required this.child, this.loading = false});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  String _loadingText = "Please wait";
  int _dotCount = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 300), (timer) {
      if (!mounted) return;

      setState(() {
        _dotCount = (_dotCount + 1) % 4;
        _loadingText = "Please wait${"." * _dotCount}";
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // Cancel the timer in dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: widget.loading == true ? true : false,
      child: Stack(
        children: [
          widget.child,
          if (widget.loading == true)
            const ModalBarrier(
              dismissible: false,
              color: Colors.black45,
            ),
          if (widget.loading == true)
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                    child: SizedBox(
                      height: 50,
                      width: 50,
                      child: Stack(
                        children: [
                          Container(
                            height: 55,
                            width: 55,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(100)),
                            child: Center(
                                child: Image.asset(
                                  appLogo,
                                  height: 40,
                                  width: 40,
                                )),
                          ),
                          const Center(
                              child: CircularProgressIndicator(
                                strokeAlign: 6,
                                color: AppColors.blueColor,
                                strokeWidth: 2.5,
                              ))
                        ],
                      ),
                    )),
                const SizedBox(height: 5),
                Text(
                  " $_loadingText",
                  style:
                  w_500.copyWith(color: AppColors.whiteColor, fontSize: 12),
                )
              ],
            ),
        ],
      ),
    );
  }
}
