import 'package:appnooots/screens/loginscreen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';


class Registerscreen extends StatefulWidget {
  const Registerscreen({super.key});

  @override
  State<Registerscreen> createState() => RegisterscreenState();
}
  class RegisterscreenState  extends State<Registerscreen> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final usersRef = FirebaseDatabase.instance.ref("users");

  void registerUser() async {
    if (usernameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }
    await usersRef.push().set({
      "username": usernameController.text,
      "email": emailController.text,
      "password": passwordController.text,
    });
    print("User Registered");

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("Register Screen"),
      ),

      body: Padding(
        padding:  EdgeInsets.all(20),
        child: Column(
          children: [
             SizedBox(height: 30),
                 Text(
              "Create Account",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 30),

            TextField(
              controller: usernameController,
              decoration: InputDecoration(
                labelText: "Username",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),

             SizedBox(height: 15),

            TextField(
              obscureText: true,
              controller: passwordController,
              decoration: InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),

          SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  registerUser();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black87.withOpacity(0.7), // لون الخلفية
                  foregroundColor: Colors.white, // لون النص
                ),
                child:  Text("Register"
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }


}


