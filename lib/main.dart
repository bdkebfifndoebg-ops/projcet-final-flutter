import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/splashscreen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "1:717810156453:android:62269c300188fa652f9e4c",
      appId: "1:717810156453:android:62269c300188fa652f9e4c",
      messagingSenderId: "717810156453",
      storageBucket: "appnooots.firebasestorage.app",
      projectId: "appnooots",
    databaseURL: "https://appnooots-default-rtdb.firebaseio.com/"
    ),
  );   // ضروري مع Firebase

  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData.light(),
    home: splashscreen(),
  ));
}




