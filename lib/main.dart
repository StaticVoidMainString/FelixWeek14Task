import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  String token = "Getting token...";

  @override
  void initState() {
    super.initState();

    getToken();

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print("Message received!");

      if (message.notification != null) {
        print(message.notification!.title);
        print(message.notification!.body);
      }
    });
  }

  Future<void> getToken() async {

    FirebaseMessaging messaging = FirebaseMessaging.instance;

    NotificationSettings settings =
        await messaging.requestPermission();

    if (settings.authorizationStatus ==
        AuthorizationStatus.authorized) {

      String? myToken = await messaging.getToken();

      print("FCM TOKEN:");
      print(myToken);

      setState(() {
        token = myToken ?? "No Token";
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Firebase FCM Lab"),
        ),

        body: Padding(
          padding: EdgeInsets.all(20),

          child: SingleChildScrollView(
            child: Column(
              children: [

                SizedBox(height: 20),

                Text(
                  "DEVICE TOKEN",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 20),

                SelectableText(
                  token,
                  style: TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}