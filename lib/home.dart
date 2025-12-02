import 'package:flutter/material.dart';
import 'package:new_app/course_details.dart';
import 'package:new_app/maditatev2.dart';
import 'package:new_app/musicv2.dart';
import 'package:new_app/sleep.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedIndex = 0;
  Widget _buildBasicCard() {
    return Container(
      width: 182,
      height: 210,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xFF8E97FD),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: Image.asset(
              "assets/image/home1.png",
              height: 73,
              width: 98,
              fit: BoxFit.cover,
            ),
          ),

          Text(
            "Basic",
            style: TextStyle(
              color: Colors.white,
              fontFamily: "Inter",
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
              fontSize: 18,
            ),
          ),
          Text(
            "COURSE",
            style: TextStyle(
              fontSize: 11,
              color: Colors.white,
              fontFamily: "Inter",
              fontWeight: FontWeight.w400,
              letterSpacing: 2,
            ),
          ),
          SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "3-10 MIN",
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.white,
                  fontFamily: "HelveticaNeue",
                  fontWeight: FontWeight.w400,
                  letterSpacing: 2,
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                ),
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                child: Text(
                  "START",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.black,
                    fontFamily: "HelveticaNeue",
                    fontWeight: FontWeight.w400,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRelaxCard() {
    return Container(
      width: 182,
      height: 210,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.orangeAccent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: Image.asset(
              "assets/image/home2.png",
              height: 73,
              width: 98,
              fit: BoxFit.cover,
            ),
          ),

          Text(
            "Relaxation",
            style: TextStyle(
              color: Colors.black,
              fontFamily: "Inter",
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
              fontSize: 18,
            ),
          ),
          Text(
            "MUSIC",
            style: TextStyle(
              fontSize: 11,
              color: Colors.black,
              fontFamily: "Inter",
              fontWeight: FontWeight.w400,
              letterSpacing: 2,
            ),
          ),
          SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "3-10 MIN",
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.black,
                  fontFamily: "HelveticaNeue",
                  fontWeight: FontWeight.w400,
                  letterSpacing: 2,
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(25),
                ),
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                child: Text(
                  "START",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white,
                    fontFamily: "HelveticaNeue",
                    fontWeight: FontWeight.w400,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  late final Widget _homePageContent = _HomeContent(
    buildBasicCard: _buildBasicCard,
    buildRelaxCard: _buildRelaxCard,
  );

  late final List<Widget> _pages = [
    _homePageContent,
    const Sleep(),
    const Maditatev2(),
    const Musicv2(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _pages[_selectedIndex],

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.3),
              blurRadius: 12,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          elevation: 0,
          iconSize: 32,
          selectedItemColor: Color(0xFF8E97FD),
          unselectedItemColor: Colors.grey.shade400,
          selectedLabelStyle: TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 14,
            fontFamily: "HelveticaNeue",
          ),
          unselectedLabelStyle: TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 12,
            fontFamily: "HelveticaNeue",
          ),
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home, color: Color(0xFF8E97FD)),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.nightlight_round_outlined),
              activeIcon: Icon(
                Icons.nightlight_round,
                color: Color(0xFF8E97FD),
              ),
              label: 'Sleep',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.spa_outlined),
              activeIcon: Icon(Icons.spa, color: Color(0xFF8E97FD)),
              label: 'Meditate',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.music_note_outlined),
              activeIcon: Icon(Icons.music_note, color: Color(0xFF8E97FD)),
              label: 'Music',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person, color: Color(0xFF8E97FD)),
              label: 'Afsar',
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  final Widget Function() buildBasicCard;
  final Widget Function() buildRelaxCard;

  const _HomeContent({
    required this.buildBasicCard,
    required this.buildRelaxCard,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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

            SizedBox(height: 40),

            Text(
              "Good Morning, Afsar",
              style: TextStyle(
                fontFamily: "Inter",
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),

            SizedBox(height: 5),

            Text(
              "We Wish you have a good day",
              style: TextStyle(
                fontFamily: "HelveticaNeue",
                fontSize: 20,
                fontWeight: FontWeight.w300,
                color: Colors.grey,
              ),
            ),

            SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                buildBasicCard(),
                buildRelaxCard(),
              ],
            ),

            SizedBox(height: 20),


            SizedBox(height: 20),

            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Color(0xFF333242),
                borderRadius: BorderRadius.circular(10),
              ),
              padding: EdgeInsets.all(20),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Daily Thought",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontFamily: "Inter",
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      SizedBox(height: 10),

                      Text(
                        "MEDITATION . 3-10 MIN",
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.white,
                          fontFamily: "HelveticaNeue",
                          fontWeight: FontWeight.w400,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.play_arrow, color: Color(0xFF333242)),
                  ),
                ],
              ),
            ),

            SizedBox(height: 40),

            Text(
              "Recommended for you",
              style: TextStyle(
                fontSize: 24,
                color: Colors.black,
                fontFamily: "HelveticaNeue",
                fontWeight: FontWeight.w400,
              ),
            ),

            SizedBox(height: 20),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  //1st number ...................................................
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CourseDetails(),
                        ),
                      );
                    },
                    child: Container(
                      width: 161,
                      height: 162,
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
                              "assets/image/home3.png",
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            "Focus",
                            style: TextStyle(
                              color: Colors.black,
                              fontFamily: "Inter",
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1,
                              fontSize: 18,
                            ),
                          ),
                          const Text(
                            "MEDITATION.3-10 MIN",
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
                  SizedBox(width: 20),

                  //2nd number ...................................................
                  Container(
                    width: 161,
                    height: 162,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Align(
                          alignment: Alignment.center,
                          child: Image.asset(
                            "assets/image/home4.png",
                            height: 113,
                            width: 162,
                            fit: BoxFit.cover,
                          ),
                        ),

                        Text(
                          "Happiness",
                          style: TextStyle(
                            color: Colors.black,
                            fontFamily: "Inter",
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1,
                            fontSize: 18,
                          ),
                        ),
                        Text(
                          "MEDITATION.3-10 MIN",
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

                  SizedBox(width: 20),

                  //3rd number ...................................................
                  Container(
                    width: 161,
                    height: 162,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Align(
                          alignment: Alignment.center,
                          child: Image.asset(
                            "assets/image/home3.png",
                            height: 113,
                            width: 162,
                            fit: BoxFit.cover,
                          ),
                        ),

                        Text(
                          "Focus",
                          style: TextStyle(
                            color: Colors.black,
                            fontFamily: "Inter",
                            fontWeight: FontWeight.w700,
                            letterSpacing: 2,
                            fontSize: 18,
                          ),
                        ),
                        Text(
                          "MEDITATION.3-10 MIN",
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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
