import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../../exports.dart';

class NotificationService {


  Future<void> initInfo() async {
    requestNotificationPermission();
    FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
        alert: true, sound: true, badge: true);
    var androidInitialize =
    const AndroidInitializationSettings('@mipmap/ic_launcher');
    // var iOSInitialize = DarwinInitializationSettings(
    //     requestSoundPermission: true,
    //     requestBadgePermission: true,
    //     requestAlertPermission: true,
    //     onDidReceiveLocalNotification: (
    //         e,
    //         r,
    //         w,
    //         d,
    //         ) {
    //       print("--$e--$r--$w--$d");
    //     });
    // var initializationSettings =
    // InitializationSettings(android: androidInitialize, iOS: iOSInitialize);
    // FlutterLocalNotificationsPlugin().initialize(initializationSettings,
    //     onDidReceiveNotificationResponse: (payload) async {
    //       print('PayLoad---------------');
    //       NotificationResponse data = payload;
    //       var message = await jsonDecode(data.payload!);
    //       print(message);
    //       if (message["type"] == "message") {
    //         // navigatorKey.currentState?.push(MaterialPageRoute(
    //         //   builder: (_) => const MessageScreen(),
    //         // ));
    //       } else if (message["type"] == "details") {
    //         // navigatorKey.currentState?.push(MaterialPageRoute(
    //         //   builder: (_) => const DetailsScreen(),
    //         // ));
    //       }
    //     });
    DarwinNotificationDetails iosNotificationDetails =
    const DarwinNotificationDetails(
      threadIdentifier: "Let Wolf",
    );
    FirebaseMessaging.onMessage.listen((remoteMessage) async {
      BigTextStyleInformation bigTextStyleInformation = BigTextStyleInformation(
          remoteMessage.notification!.body.toString(),
          htmlFormatBigText: true,
          contentTitle: remoteMessage.notification?.title,
          htmlFormatContentTitle: true);
      AndroidNotificationDetails androidPlatformChannelSpecifics =
      AndroidNotificationDetails('Let Wolf', 'Let Wolf',
          styleInformation: bigTextStyleInformation,
          playSound: true,
          priority: Priority.high,
          importance: Importance.high);
      NotificationDetails platformChannelSpecifics = NotificationDetails(
          android: androidPlatformChannelSpecifics,
          iOS: iosNotificationDetails);
      if (!Platform.isIOS) {
        // await FlutterLocalNotificationsPlugin().show(
        //     0,
        //     remoteMessage.notification?.title,
        //     remoteMessage.notification?.body,
        //     platformChannelSpecifics,
        //     payload: jsonEncode(remoteMessage.data));
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((event) {
      print("1111111111111111$event");
    });
  }
  FirebaseMessaging messaging = FirebaseMessaging.instance;
  Future<void> requestNotificationPermission() async {
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      announcement: true,
      badge: true,
      carPlay: true,
      criticalAlert: true,
      provisional: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      if (kDebugMode) {
        print("user granted permission");
      }
    } else if (settings.authorizationStatus ==
        AuthorizationStatus.provisional) {
      AppSettings.openAppSettings();
    } else {
      AppSettings.openAppSettings();
      if (kDebugMode) {
        print("permission denied");
      }
    }
  }


}
