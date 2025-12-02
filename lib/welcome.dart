import 'package:flutter/material.dart';
import 'package:new_app/topic.dart';

class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF8E97FD), // background purple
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
                    color: Colors.white,
                  ),
                ),
                Image.asset("assets/image/logo.png", height: 40),

                Text(
                  "Moon",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 3,
                    color: Colors.white,
                  ),
                ),
              ],
            ),

            SizedBox(height:75),

            Text(
              "Hi Afsar, Welcome",
              style: TextStyle(
                fontFamily: "HelveticaNeue",
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            Text(
              "to Silent Moon",
              style: TextStyle(
                fontFamily: "HelveticaNeue",
                fontSize: 28,
                fontWeight: FontWeight.w300,
                color: Colors.white,
              ),
            ),
            SizedBox(height:15),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 49),
              child: Text(
                "Explore the app, Find some peace of mind to prepare for meditation.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: "HelveticaNeue",
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
            ),

            SizedBox(height:96),

            Expanded(
              child: Center(
                child: Image.asset("assets/image/welcome.png", height: 258),
              ),
            ),

            SizedBox(height:84),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) =>Topic()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  minimumSize: Size(double.infinity, 63),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(38),
                  ),
                ),
                child: Text(
                  "GET STARTED",
                  style: TextStyle(
                    fontSize: 15,
                    fontFamily: "HelveticaNeue",
                    letterSpacing: 3,
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                  ),
                ),
              ),
            ),

            SizedBox(height: 118),
          ],
        ),
      ),
    );
  }
}
