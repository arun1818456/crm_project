

import '../../exports.dart';

class MyFolderTextWidget extends StatelessWidget {
  final GestureTapCallback? onTap;
  final String? count;
  final String title;
  const MyFolderTextWidget({super.key, this.onTap, this.count="", required this.title});

  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        color: Colors.transparent,
        child: Row(
          children: [
            gap(width: 20),
            Image.asset(
              folderIcon,
              height: 20,
              width: 20,
            ),
             gap(width: 16),
             Text(title),
            const Spacer(),
            if(count != null)
            Text(count??""),
            gap(width: 22)
          ],
        ),
      ),
    );
  }
}
