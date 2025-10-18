import 'package:flutter/material.dart';
import 'package:transaction_app/Textfields/mytextfield.dart';
import 'package:transaction_app/pages/dashboardpage.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final TextEditingController usernamecontroller = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
          child: Center(
        child: ListView(
          children: [
            const SizedBox(
              height: 30,
            ),
            Center(
              child: Text(
                "Login ",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 50,
                    fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(
              height: 45,
            ),

            // Textfields
            Mytextfield(
              controller: usernamecontroller,
              hintText: "Email",
              obscureText: false,
            ),
            Mytextfield(
              controller: passwordController,
              hintText: "Password",
              obscureText: true,
            ),

            const SizedBox(
              height: 45,
            ),

            //  Login button;

            GestureDetector(
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => Dashboardpage()));
              },
              child: Container(
                padding: EdgeInsets.all(25),
                margin: EdgeInsets.symmetric(horizontal: 25),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: Colors.greenAccent,
                ),
                child: Center(
                    child: Text(
                  "LOGIN",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold),
                )),
              ),
            ),
            const SizedBox(
              height: 40,
            ),

            // Forgot Password;

            Text(
              "Forgot Password ?",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.normal),
            )
          ],
        ),
      )),
    );
  }
}
