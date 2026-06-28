import 'package:http/http.dart' as http;
import 'package:googleapis_auth/auth_io.dart' as auth;
import '../../../exports.dart';

class PushNotificationServices {
  Future<String> getAccessToken() async {
    final serviceAccountJson = {
      "private_key_id": "65c8e738d80ebd841f56db2984f878f65625355a",
      "private_key":
          "-----BEGIN PRIVATE KEY-----\nMIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQC9j8I2/poe9oaB\nJPfLKELmMASbOG6dmspT2VcRqWvLB0krKwnCiL/GmopXvsCloVVdZCC+J9E7QI+u\nI7rD8rPAgTy50N7NLoOd3jQDCVkCfew8mWqJaV/xvTXeCZYhCcAhfK8yAXcNw46b\n7zVN7VXMrNZwtCi+vif+8H95bJU67sAqTnIrhJQnA1RzVpRfBxdfl0KmCiNYumGu\nQBS2JAdYYOrv9p0Y/+ldtyDUh3HW1n7NC5wD9L/c5fZq+8jpkZogbMq9vktZHGyi\n4WWrWxr82hCLYrnIWam5aR8cgMhiwuLzfB/JVumeVxWeo0j/NQEd7KSk5BY1ZJBi\nILOr4J/fAgMBAAECggEAAdRlZTg1nJ7lrpqTB274DTHhdO4XFYZarHNfczOe3QUa\nIESKpm6cnYxqmpGkNKvrsd8Sr4xT+4lJIuNx+FWkhWDeiS7lye02Jt45DJVPqFg2\nzvOAtXZC6tCzk9UStnbsfGZCjO4n1Sq/w+vU30+vI8DlCiBOePH+Efq826126iNC\n+41BtqhAVpKmaRJlHfZdMucFmUADIsZwnITXxw7V2+4OvN/W8AWAL38X8C39gN8j\nhrtbYdHNtATn1k7z1sFURKQ968eddG6svVOa6y6PX5swFnX/Q1xsrN+2dUysgfCk\nsmt3ZpO+AXnZoeVRgSF3tGljbnDxuyUSLt6Hh2ocIQKBgQDmSJ/9RaSGWRQsEaQD\ndKEfgrcrdwmHt7luecF9wOdeZ9224B+lgO1hpzNMdqfSmbC5orDefz6bu8p7Phw4\n7e7rHPOIrAZucCu0T9B6XS1yfx9ioq6bH6s7AMZRDifqdoxLXyMXHMI+NRR6VXtE\nf33jtcfn15qXdhgXFA/av8iEdQKBgQDSuvcFd7I1l/+kN0h1e5sIscXBgkvXUjOc\nrJ8TpRcOf3ZUaErm//XFSTEJnk6jKxS6O7AkpRHpWLWOOZ6it6LY/5EyVceNG4hp\ndzvVXU4n9hoUnO7a0Fo9odDdI/lSHIrbt266m5Vb1CiaseCSMUXsi4u1s7JqXFf2\nNQh6A7Z4gwKBgDvwN0RS9inJ0chOpyQHHVD4UvjLOP3MQkWRB13V8eLOohTRbStE\nzYSXYnDKiY/1VNxcjjC7ae5bCK7fUbU3qPIlTPYL4HiqVZXPGHJhAk1E7URdF5lk\nusrWvsemKZmLVaTglF+VqrFKW5Qj37vKe1fjnq6nnaNCp66KGD5VoLlpAoGAa9vW\nY64IQPYzmtHQ/JDvoVucZJdUSjmAwUh5g4yUaI9E+Z8H94Q7P2de+hVVGp8KVOgI\nGDmFGXKWOt2zHIXxjDADGUhegxL8lz64GVVQk5ObdcF9X/IUvkb8qLOpASYqzJru\nygSoRgApaERzNWCS8afbMn1vbJEnVJWAaTNNShECgYAKiGObqhVMqvX+QtR9jbs+\n8pUhEPq+S3NrnPZNR4ymt7/zGgjCGmqKfSHM8gBk1AaArPA6gQi1A93d6mf73874\nhFe3xX0M04O2UdZizaZVGrMBzG3e/ixgJBJcIKv7SsAlIqRUXOsS61Yr/ye9Edx8\nYrgmM5T/FU+YnxmEWILG6A==\n-----END PRIVATE KEY-----\n",
      "client_email": "let-wolf-easy-to-work@crmproject-a2af0.iam.gserviceaccount.com",
      "client_id": "106905806987467651460",
      "type": "service_account"
    };
    List<String> scopes = [
      "https://www.googleapis.com/auth/cloud-platform",
      "https://www.googleapis.com/auth/firebase.messaging"
    ];

    http.Client client = await auth.clientViaServiceAccount(
      auth.ServiceAccountCredentials.fromJson(serviceAccountJson),
      scopes,
    );
    auth.AccessCredentials credentials =
        await auth.obtainAccessCredentialsViaServiceAccount(
      auth.ServiceAccountCredentials.fromJson(serviceAccountJson),
      scopes,
      client,
    );
    client.close();
    print(
        "--------------------------------------------------------------------${credentials.accessToken.data}");
    return credentials.accessToken.data;
  }

  Future<void> sendFCMMessage(
      {required String title,
      required String body,
      required String fcm,
      required String type,/// "message","lead_share"
      }) async {
    final String serverKey = await getAccessToken();
    const String fcmEndpoint = 'https://fcm.googleapis.com/v1/projects/crmproject-a2af0/messages:send';

    final Map<String, dynamic> message = {
      'message': {
        'token': fcm,
        'notification': {'body': body, 'title': title},
        'data': {
          'type': type,
        },
      }
    };
    final http.Response response = await http.post(
      Uri.parse(fcmEndpoint),
      headers: <String, String>{
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $serverKey',
      },
      body: jsonEncode(message),
    );

    if (response.statusCode == 200) {
      print('FCM message sent successfully');
    } else {
      print('Failed to send FCM message: ${response.statusCode}');
    }
  }
}
