import 'package:categoryapi/login/screens/loginpage.dart';
import 'package:categoryapi/reusablewidgets/button/login_bt.dart';
import 'package:categoryapi/reusablewidgets/textfield/normal_tf.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //appBar: AppBar(),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Login",
            style: TextStyle(
              color: Color(0xFF009DCD),
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "Login to your account so you can explore the\n inventory",
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                NormalTextField(hintText: "First Name"),
                SizedBox(height: 15),
                NormalTextField(hintText: "Last Name"),
                SizedBox(height: 15),
                NormalTextField(hintText: "Email"),
                SizedBox(height: 15),
                NormalTextField(hintText: "Password"),
                SizedBox(height: 20),
                LoginButton(title: "Sign Up", onPressed: () {}),
              ],
            ),
          ),
          SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Already have an account?"),
              SizedBox(width: 5),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginPage()),
                  );
                },
                child: Text(
                  "Login Now",
                  style: TextStyle(color: Color(0xFF009DCD)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
