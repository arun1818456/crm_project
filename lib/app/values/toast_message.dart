

import '../../exports.dart';

class Message {
  toast(message, {alert = false, error = false, success = false}) {
    Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.TOP,
        timeInSecForIosWeb: 1,
        backgroundColor: alert
            ? Colors.orange
            : error
                ? Colors.red
                : Colors.green,
        textColor: alert
            ? Colors.black
            : Colors.white,
        fontSize: 16.0);
  }
}
