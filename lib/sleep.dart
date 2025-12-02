import 'package:flutter/material.dart';
import 'package:new_app/inter_sleep.dart';


class Sleep extends StatefulWidget {
  const Sleep({super.key});

  @override
  State<Sleep> createState() => _SleepState();
}

class _SleepState extends State<Sleep> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/image/ws.png",
              fit: BoxFit.cover,
            ),
          ),

          // 🌙 Overlay Content
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children:[
                  SizedBox(height:65,),
                  Text(
                    'Welcome to Sleep',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      fontFamily: "Inter",
                      letterSpacing: 1,
                    ),
                  ),

                  SizedBox(height: 16),
                  Text(
                    'Explore the new king of sleep. It uses sound and visualization to create perfect conditions for refreshing sleep.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontFamily: "inter",
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 400,),


                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => InterSleep(),));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF8E97FD),
                      minimumSize: Size(double.infinity, 63),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(38),
                      ),
                    ),
                    child: Text(
                      "GET STARTED",
                      style: TextStyle(
                        fontSize: 14,
                        fontFamily: "HelveticaNeue",
                        letterSpacing: 2,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

        ],
      ),
    );
  }
}