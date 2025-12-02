import 'package:flutter/material.dart';
import 'package:new_app/play_option.dart';

class InterSleep extends StatefulWidget {
  const InterSleep({super.key});

  @override
  State<InterSleep> createState() => _InterSleepState();
}

class _InterSleepState extends State<InterSleep> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/image/s1.png",
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(top: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  // A. হেডার টেক্সট সেকশন
                  _buildHeaderSection(),
                  const SizedBox(height: 32),

                  // B. ক্যাটাগরি আইকন সেকশন
                  _buildCategoryIconsSection(),
                  const SizedBox(height: 32),

                  // C. ফিচার্ড কার্ড সেকশন (The Ocean Moon)
                  _buildFeaturedCard(),
                  const SizedBox(height: 32),

                  // D. স্টোরি গ্রিড সেকশন (Night Island, Sweet Sleep)
                  _buildStoryGridSection(),
                  const SizedBox(height: 100), // Bottom Bar এর জন্য অতিরিক্ত স্পেস
                ],
              ),
            ),
          ),
        ],
      ),

      // 3. নিচের নেভিগেশন বার
      bottomNavigationBar: _buildBottomNavBar(context),
    );
  }

  Widget _buildHeaderSection() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Text(
            'Sleep Stories',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Soothing bedtime stories to help you fall into a deep and natural sleep',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  // ৩. ক্যাটাগরি আইকন সেকশন
  Widget _buildCategoryIconsSection() {
    final List<Map<String, dynamic>> categories = [
      {'label': 'All', 'icon': Icons.all_inclusive, 'color': const Color(0xFF6761A3)},
      {'label': 'My', 'icon': Icons.favorite_border, 'color': Color.fromRGBO(255, 255, 255, 0.1)},
      {'label': 'Anxious', 'icon': Icons.sentiment_dissatisfied, 'color': Color.fromRGBO(255, 255, 255, 0.1)},
      {'label': 'Sleep', 'icon': Icons.nightlight_outlined, 'color': Color.fromRGBO(255, 255, 255, 0.1)},
      {'label': 'Kids', 'icon': Icons.face, 'color': Color.fromRGBO(255, 255, 255, 0.1)},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: categories.map((cat) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                      color: cat['color'] as Color,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.white12, width: 1.5)
                  ),
                  child: Icon(cat['icon'] as IconData, color: Colors.white, size: 45),
                ),
                const SizedBox(height: 8),
                Text(
                  cat['label'] as String,
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  // ৪. ফিচার্ড কার্ড সেকশন (The Ocean Moon)
  Widget _buildFeaturedCard() {
    return Container(
      height: 250,
      margin: const EdgeInsets.symmetric(horizontal: 24.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: AssetImage('assets/image/s2.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          // লক আইকন (উপরে বামে)
          const Positioned(
            top: 15,
            left: 15,
            child: Icon(Icons.lock_outline, color: Colors.white70, size: 20),
          ),

          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'The Ocean Moon',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Non-stop 8- hour mixes of our\nmost popular sleep audio',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF4C4282),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10)
                  ),
                  child: const Text('START', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


  // ৫. স্টোরি গ্রিড সেকশন (Modified to pass onTap action)
  Widget _buildStoryGridSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // Night Island Card - 💡 Clickable logic add kora holo
          Expanded(
            child: _storyItemCard(
              title: 'Night Island',
              duration: '45 MIN',
              type: 'SLEEP MUSIC',
              imagePath: 'assets/image/s3.png',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PlayOption(),
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: 20),
          // Sweet Sleep Card - Ekhaneo clickable logic add kora holo
          Expanded(
            child: _storyItemCard(
              title: 'Sweet Sleep',
              duration: '',
              type: 'SLEEP MUSIC',
              imagePath: 'assets/image/s4.png',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PlayOption(),
                  ),
                );
              },
            ),
          ),

        ],
      ),
    );
  }


  // স্টোরি আইটেম কার্ড তৈরির ফাংশন (Modified to accept onTap and use InkWell)
  Widget _storyItemCard({
    required String title,
    required String duration,
    required String type,
    required String imagePath,
    required VoidCallback onTap, // 💡 New parameter for click action
  }) {
    return InkWell( // 💡 InkWell added to make the whole card clickable and show splash effect
      onTap: onTap,
      borderRadius: BorderRadius.circular(15), // Matching the container's corner
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // ইমেজ কন্টেইনার
          Container(
            height: 122,
            width: 177,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height:11),
          // টাইটেল
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.white,
              fontFamily: "Inter",
            ),
          ),
          const SizedBox(height: 4),
          // ডিউরেশন ও টাইপ
          Row(
            children: [
              if (duration.isNotEmpty)
                Text(
                  duration,
                  style: const TextStyle(fontSize: 12, color: Colors.white54),
                ),
              if (duration.isNotEmpty) const Text(' • ', style: TextStyle(color: Colors.white54)),
              Text(
                type,
                style: const TextStyle(fontSize: 12, color: Colors.white54),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ৬. Bottom Navigation Bar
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
