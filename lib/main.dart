import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:ht_tuan_kiem_nmcd1/actions/loginAction.dart';
import 'package:ht_tuan_kiem_nmcd1/models/user_model.dart';
import 'package:ht_tuan_kiem_nmcd1/screens/CheckingDevicesScreen.dart';
import 'package:ht_tuan_kiem_nmcd1/screens/EquipmentFailureScreen.dart';
import 'package:ht_tuan_kiem_nmcd1/screens/EquipmentPatrolScreen.dart';
import 'package:ht_tuan_kiem_nmcd1/screens/HomeScreen.dart';
import 'package:ht_tuan_kiem_nmcd1/screens/LoginScreen.dart';
import 'package:ht_tuan_kiem_nmcd1/screens/QRViewSreen.dart';
import 'package:ht_tuan_kiem_nmcd1/screens/ResetPasswordScreen.dart';
import 'package:ht_tuan_kiem_nmcd1/screens/UserScreen.dart';
import 'package:provider/provider.dart';

import 'models/user_provider.dart';

void main() {
  HttpOverrides.global = new MyHttpOverrides();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        // Add other providers here if needed
      ],
      child: MyApp(),
    ),
  );

}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  @override
  Widget build(BuildContext context) {
    User? user = Provider.of<AuthProvider>(context, listen: false).user;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        textSelectionTheme: TextSelectionThemeData(
            cursorColor: Colors.blue,
            selectionColor: Colors.blue,
            selectionHandleColor: Colors.blue
        ),
      ),

      routes:{
        '/login': (context) => LoginScreen(),
        '/checking': (context) => CheckingDevicesScreen(),
        '/patrol': (context) => EquipmentPatrolScreen(),
        '/failure': (context) => EquipmentFailureScreen(),
        '/user': (context) => UserScreen(),
        '/resetpass': (context) => ResetPasswordScreen(),
        '/qrview': (context) => QRViewScreen(),
        '/': (context) => HomeScreen()

      },
      initialRoute: "/login",
      builder: FToastBuilder(),
    );
  }
}




//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//         textSelectionTheme: TextSelectionThemeData(
//             cursorColor: Colors.blue,
//             selectionColor: Colors.blue,
//             selectionHandleColor: Colors.blue
//         ),
//       ),
//
//       routes: {
//
//         '/login': (context) => LoginScreen(),
//         '/checking': (context) => CheckingDevicesScreen(),
//         '/patrol': (context) => EquipmentPatrolScreen(),
//         '/failure': (context) => EquipmentFailureScreen(),
//         '/user': (context) => UserScreen(),
//         '/resetpass': (context) => ResetPasswordScreen(),
//         '/': (context) => HomeScreen()
//
//       },
//       initialRoute: "/login",
//       builder: FToastBuilder(),
//     );
//   }
//
// }

// class MyHttpOverrides extends HttpOverrides{
//   @override
//   HttpClient createHttpClient(SecurityContext? context)
//   { return super.createHttpClient(context) ..badCertificateCallback =
//   (X509Certificate cert, String host, int port) => true; }
// }

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}