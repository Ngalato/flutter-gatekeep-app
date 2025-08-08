import 'package:budget_app_v2/mobile/noti_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:url_strategy/url_strategy.dart';

import 'firebase_options.dart';
import 'responsive_handler.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await NotiService().initNotification();

//   NotiService().initNotification();
//   if (kIsWeb) {
//     setPathUrlStrategy();
//     await Firebase.initializeApp(
//       options: DefaultFirebaseOptions.currentPlatform,
//     );
//   } 
//       await Firebase.initializeApp(
//       options: DefaultFirebaseOptions.currentPlatform,
//     );
//   // else {
//   //   await Firebase.initializeApp( options: FirebaseOptions(apiKey: "AIzaSyA9Zjr9zfv-5LaSl_zXj3vh1wfcB6_ijl8",
//   // authDomain: "budget-app-6bc5f.firebaseapp.com",
//   // projectId: "budget-app-6bc5f",
//   // storageBucket: "budget-app-6bc5f.firebasestorage.app",
//   // messagingSenderId: "803635630803",
//   // appId: "1:803635630803:web:168c4365e98ce1b77c7a26",
//   // measurementId: "G-YR4MXR8K9X"
//   // ));
//   // }
//   runApp(
//     ProviderScope(
//       child: MyApp(),
//     ),
//   );
// }

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Ask for notification permission
  await requestNotificationPermission();

  // Web-specific routing strategy
  if (kIsWeb) {
    setPathUrlStrategy();
  }

  // Initialize Firebase ONCE
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize notifications
  await NotiService().initNotification();

  runApp(
    ProviderScope(
      child: MyApp(),
    ),
  );
}


class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
     // theme: ThemeData(useMaterial3: true),
      home: ResponsiveHandler(),
    );
  }
}
