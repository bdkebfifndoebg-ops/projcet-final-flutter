import 'package:flutter/material.dart';
import 'dart:async';
import '../screens/loginscreen.dart';

class splashscreen extends StatefulWidget {
@override
_splashsreenState createState() => _splashsreenState();
}

class _splashsreenState extends State<splashscreen> {
@override
void initState() {
super.initState();
// تايمر 3 ثواني ثم الانتقال لشاشة تسجيل الدخول
Timer(Duration(seconds: 3), () {
Navigator.pushReplacement(
context,
MaterialPageRoute(builder: (context) =>  LoginScreen()),
);
});
}

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: Color(0xFFFFBCD9), // لون غزل البنات
body: SafeArea(
child: Stack(
children: [
// الجملة الترحيبية أعلى الشاشة وفي الوسط
Align(
alignment: Alignment.topCenter,
child: Padding(
padding:  EdgeInsets.only(top: 40),
child: Text(
"Welcome to Note App",
textAlign: TextAlign.center,
style: TextStyle(
fontSize: 28,
fontWeight: FontWeight.bold,
color: Colors.black,
),
),
),
),

// باقي العناصر في الوسط
Center(
child: Column(
mainAxisSize: MainAxisSize.min,
children: [
Text(
"Organize your tasks easily!",
textAlign: TextAlign.center,
style: TextStyle(
fontSize: 18,
color: Colors.black54,
),
),
SizedBox(height: 30),
Image(
image: AssetImage('images/studying.png'),
height: 70,
width: 70,
),
],
),
),
],
),
),
);
}
}

