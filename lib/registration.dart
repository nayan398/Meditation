import 'package:flutter/material.dart';
import 'package:new_app/create_account.dart';
import 'package:new_app/singup.dart';

class Registration extends StatefulWidget {
  const Registration({super.key});

  @override
  State<Registration> createState() => _RegistrationState();
}

class _RegistrationState extends State<Registration> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Silent",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 3,
                    color: Colors.black,
                  ),
                ),
                Image.asset("assets/image/logo.png", height: 40),

                Text(
                  "Moon",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 3,
                    color: Colors.black,
                  ),
                ),
              ],
            ),

            SizedBox(height: 80),

            Expanded(
              child: Center(
                child: Image.asset("assets/image/singup.png", height: 260),
              ),
            ),

            SizedBox(height: 14),

            Text(
              "We are what we do",
              style: TextStyle(
                fontFamily: "Inter",
                fontSize: 30,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 15),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                "Thousand of people are usign silent moon for smalls meditation",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: "HelveticaNeue",
                  fontSize: 16,
                  color: Colors.grey,
                  height: 1.5,
                ),
              ),
            ),

            SizedBox(height: 74),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>Create()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF8E97FD),
                  minimumSize: Size(double.infinity, 63),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(38),
                  ),
                ),
                child: Text(
                  "SIGN UP",
                  style: TextStyle(
                    fontSize: 14,
                    fontFamily: "HelveticaNeue",
                    letterSpacing: 5,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "ALREADY HAVE AN ACCOUNT? ",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                    fontFamily: "HelveticaNeue",
                    fontWeight: FontWeight.w400,
                    letterSpacing: 2,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>Sing()),
                    );

                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                  ),
                  child: Text(
                    "LOG IN",
                    style: TextStyle(
                      fontSize: 14,
                      fontFamily: "HelveticaNeue",
                      letterSpacing: 1,
                      color: Color(0xFF8E97FD),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 94),
          ],
        ),
      ),
    );
  }
}
