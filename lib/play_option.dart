import 'package:flutter/material.dart';
import 'package:new_app/music.dart';
import 'package:new_app/sleep_music.dart';

class PlayOption extends StatefulWidget {
  const PlayOption({super.key});

  @override
  State<PlayOption> createState() => _PlayOptionState();
}

class _PlayOptionState extends State<PlayOption> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1034),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top section with image
            Stack(
              children: [
                Container(
                  height: 290,
                  width: 420,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: AssetImage('assets/image/p1.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  top: 50,
                  left: 20,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 28,
                      child: Icon(
                          Icons.arrow_back,
                          color: Colors.black,
                        size: 30,
                      ),
                    ),
                  ),
                ),

                Positioned(
                  top: 50,
                  right: 20,
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.grey,
                        radius: 28,
                        child: const Icon(
                          Icons.favorite_border,
                          color: Colors.white,
                          size: 30,

                        ),
                      ),
                      const SizedBox(width: 15),
                      CircleAvatar(
                        backgroundColor: Colors.grey,
                        radius: 28,
                        child: const Icon(
                          Icons.download_outlined,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 30),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title and info
                  const Text(
                    "Night Island",
                    style: TextStyle(
                      fontSize:38,
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontFamily: "Inter",
                    ),
                  ),
                  SizedBox(height:15),
                  const Text(
                    "45 MIN · SLEEP MUSIC",
                    style: TextStyle(
                      fontSize:14,
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                      fontFamily: "Inter",
                      letterSpacing:2,
                    ),
                  ),
                  SizedBox(height:20),
                  Text(
                    "Ease the mind into a restful night’s sleep with these deep, ambient tones.",
                    style: TextStyle(
                      fontSize:16,
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                      fontFamily: "HelveticaNeue",
                    ),
                    textAlign: TextAlign.start,
                  ),
                  SizedBox(height: 30,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const Icon(
                          Icons.favorite,
                          color: Colors.red,
                          size: 25
                      ),

                      SizedBox(width: 5),
                      const Text(
                        "24,234 Favorites",
                        style: TextStyle(
                          fontSize:14,
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                          fontFamily: "HelveticaNeue",
                        ),
                      ),
                      SizedBox(width: 49),
                      const Icon(
                          Icons.headphones,
                          color: Colors.white,
                          size: 25
                      ),

                      SizedBox(width: 5),
                      const Text(
                        "34,234 Listening",
                        style: TextStyle(
                          fontSize:14,
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                          fontFamily: "HelveticaNeue",
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Container(
              height:1,
              width:375,
              color: Colors.grey,
            ),
            SizedBox(height: 30,),

            // Related Section
            const Padding(
              padding: EdgeInsets.only(left: 20,),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Related",
                  style: TextStyle(
                    fontSize:24,
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
                    fontFamily: "HelveticaNeue",
                  ),
                ),
              ),
            ),

            SizedBox(height: 20,),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  //1st number ...................................................
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Music()),
                      );
                    },
                    child: Container(
                      width: 178,
                      height: 175,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Align(
                            alignment: Alignment.center,
                            child: Image.asset(
                              "assets/image/p2.png",
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            "Moon Clouds",
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: "Inter",
                              fontWeight: FontWeight.w700,
                              fontSize: 18,
                            ),
                          ),
                          const Text(
                            "45 MIN • SLEEP MUSIC",
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey,
                              fontFamily: "HelveticaNeue",
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 20,),

                  //2nd number ...................................................
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Music()),
                      );
                    },
                    child: Container(
                      width: 178,
                      height: 175,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Align(
                            alignment: Alignment.center,
                            child: Image.asset(
                              "assets/image/s4.png",
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            "Sweet Sleep",
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: "Inter",
                              fontWeight: FontWeight.w700,
                              fontSize: 18,
                            ),
                          ),
                          const Text(
                            "45 MIN • SLEEP MUSIC",
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey,
                              fontFamily: "HelveticaNeue",
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height:20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) =>SleepMusic()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF8E97FD),
                minimumSize:Size(375, 63),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(38),
                ),
              ),
              child: Text(
                "PLAY",
                style: TextStyle(
                  fontSize: 14,
                  fontFamily: "HelveticaNeue",
                  letterSpacing: 2,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
