import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:kolhapur_tourism/ui/Auth/ui_splash_screen.dart';
import 'package:kolhapur_tourism/util/app_util.dart';
import 'package:kolhapur_tourism/util/size_config.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  // FlutterDownloader.initialize(
  //     debug: true // optional: set false to disable printing logs to console
  // );
  print("G1---->");
  runApp(MyApp());
  //initializeNotification();
}

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

class MyApp extends StatelessWidget {
  bool isDark = false;

  MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return OrientationBuilder(
          builder: (context, orientation) {
            SizeConfig().init(constraints, orientation);
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              title: AppConstants.appName,
              theme: (isDark)
                  ? AppTheme.lightTheme(context)
                  : AppTheme.lightTheme(context),
              home: const SplashScreen(),
             
            );
          },
        );
      },
    );
  }
}
