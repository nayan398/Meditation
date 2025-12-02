import 'package:flutter/material.dart';
import 'package:new_app/music.dart';

class SleepMusic extends StatefulWidget {
  const SleepMusic({super.key});

  @override
  State<SleepMusic> createState() => _SleepMusicState();
}

class _SleepMusicState extends State<SleepMusic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1034),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 86),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Center(
                child:
                Row(
                  children: [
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

                    SizedBox(width: 80),

                    Expanded(
                      child: Text(
                        'Sleep Music',
                        style: TextStyle(
                          fontSize:24,
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontFamily: "Inter",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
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
                            "assets/image/p1.png",
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          "Night Island",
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
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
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
                          "Good Night",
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
                            "assets/image/p1.png",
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
              ],
            ),
            SizedBox(height: 20,),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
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
                            "assets/image/p3.png",
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          "Night Island",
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
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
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
                          "Good Night",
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
              ],
            ),
            SizedBox(height: 20,),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(context),
    );
  }

  Widget _buildBottomNavBar(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color:Color(0xFF1B1D4B),
        border: Border(top: BorderSide(color: Colors.white12, width: 0.5)),
      ),
      child: BottomNavigationBar(
        currentIndex:1,
        type: BottomNavigationBarType.fixed,
        backgroundColor:Colors.transparent,
        elevation:0,
        iconSize: 32,
        selectedItemColor: Color(0xFF8E97FD),
        unselectedItemColor: Colors.grey.shade400,
        selectedLabelStyle:
        TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 14,
          fontFamily: "HelveticaNeue",
        ),
        unselectedLabelStyle:
        TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 12,
          fontFamily: "HelveticaNeue",
        ),
        items:[
          BottomNavigationBarItem(
            icon: Icon(
                Icons.home_outlined
            ),
            activeIcon: Icon(
                Icons.home,
                color: Color(0xFF8E97FD)
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(
                Icons.nightlight_round_outlined
            ),
            activeIcon:
            Icon(
              Icons.nightlight_round,
              color: Color(0xFF8E97FD),
            ),
            label: 'Sleep',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.spa_outlined,
            ),
            activeIcon: Icon(
                Icons.spa,
                color: Color(0xFF8E97FD)
            ),
            label: 'Meditate',
          ),
          BottomNavigationBarItem(
            icon: Icon(
                Icons.music_note_outlined
            ),
            activeIcon: Icon(
                Icons.music_note,
                color: Color(0xFF8E97FD)
            ),
            label: 'Music',
          ),
          BottomNavigationBarItem(
            icon: Icon(
                Icons.person_outline
            ),
            activeIcon: Icon(
                Icons.person,
                color: Color(0xFF8E97FD)
            ),
            label: 'Afsar',
          ),
        ],
      ),
    );
  }


}