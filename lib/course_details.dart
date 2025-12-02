import 'package:flutter/material.dart';
class _NarratorTabBar extends StatelessWidget {
  const _NarratorTabBar();

  @override
  Widget build(BuildContext context) {
    const activeColor = Color(0xFF8E97FD);
    const inactiveColor = Color(0xFF999999);

    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.grey,
            width: 1.0,
          ),
        ),
      ),
      child: const TabBar(
        indicatorColor: activeColor, // The active tab indicator color
        labelColor: activeColor, // Color of the active tab text
        unselectedLabelColor: inactiveColor, // Color of inactive tab text
        indicatorWeight: 3.0,
        indicatorPadding: EdgeInsets.zero,
        labelStyle: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        tabs: [
          Tab(text: 'MALE VOICE'),
          Tab(text: 'FEMALE VOICE'),
        ],
      ),
    );
  }
}

// A custom widget for the individual track list items
class _TrackTile extends StatelessWidget {
  final String title;
  final String duration;
  final bool isActive;

  const _TrackTile({
    required this.title,
    required this.duration,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    const activeColor = Color(0xFF8E97FD);
    const textColor = Color(0xFF333333);
    const durationColor = Color(0xFF999999);

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(
        Icons.play_circle,
        color: isActive ? activeColor : durationColor,
        size: 40,
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
      trailing: Text(
        duration,
        style: const TextStyle(
          fontSize: 14,
          color: durationColor,
        ),
      ),
      onTap: () {
        // Handle track selection/play
      },
    );
  }
}
// --- End: Helper Widgets ---


class CourseDetails extends StatefulWidget {
  const CourseDetails({super.key});

  @override
  State<CourseDetails> createState() => _CourseDetailsState();
}

class _CourseDetailsState extends State<CourseDetails> {
  @override
  Widget build(BuildContext context) {
    // DefaultTabController added here to manage the TabBar state
    return DefaultTabController(
      length: 2, // 2 tabs: Male Voice, Female Voice
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            // Top Scrollable Section (Image and Description)
            SingleChildScrollView(
              child: Column(
                children: [
                  // Top section with image
                  Stack(
                    children: [
                      Container(
                        height: 290,
                        width: 426,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(12),
                            bottomRight: Radius.circular(12),
                          ),
                          image: DecorationImage(
                          image: AssetImage('assets/image/course.png'),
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
                            const CircleAvatar(
                              backgroundColor: Color(0x4D000000), // Semi-transparent black/grey
                              radius: 28,
                              child: Icon(
                                Icons.favorite_border,
                                color: Colors.white,
                                size: 30,
                              ),
                            ),
                            const SizedBox(width: 15),
                            const CircleAvatar(
                              backgroundColor: Color(0x4D000000), // Semi-transparent black/grey
                              radius: 28,
                              child: Icon(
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
                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title and info
                        const Text(
                          "Happy Morning",
                          style: TextStyle(
                            fontSize: 38,
                            color: Colors.black,
                            fontWeight: FontWeight.w700,
                            fontFamily: "Inter",
                          ),
                        ),
                        const SizedBox(height: 15),
                        const Text(
                          "COURSE",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                            fontWeight: FontWeight.w600,
                            fontFamily: "Inter",
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          "Ease the mind into a restful night’s sleep with these deep, ambient tones.",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                            fontWeight: FontWeight.w400,
                            fontFamily: "HelveticaNeue",
                          ),
                          textAlign: TextAlign.start,
                        ),
                        const SizedBox(height: 30),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.favorite,
                              color: Colors.red,
                              size: 25,
                            ),
                            const SizedBox(width: 5),
                            const Text(
                              "24,234 Favorites",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                                fontWeight: FontWeight.w400,
                                fontFamily: "HelveticaNeue",
                              ),
                            ),
                            const SizedBox(width: 49),
                            const Icon(
                              Icons.headphones,
                              color: Colors.blue,
                              size: 25,
                            ),
                            const SizedBox(width: 5),
                            const Text(
                              "34,234 Listening",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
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
                    height: 1,
                    width: 375,
                    color: Colors.grey,
                  ),
                  const SizedBox(height: 30),
                  // Related Section - "Pick a Nnrrator" Title
                  const Padding(
                    padding: EdgeInsets.only(left: 20),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Pick a Nnrrator",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.black,
                          fontWeight: FontWeight.w700,
                          fontFamily: "Inter",
                        ),
                      ),
                    ),
                  ),
                   SizedBox(height:20),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: _NarratorTabBar(),
            ),
            const SizedBox(height: 0),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TabBarView(
                  children: [
                    ListView(
                      // padding: EdgeInsets.zero, // Remove default padding
                      children: const <Widget>[
                        _TrackTile(title: 'Focus Attention', duration: '10 MIN', isActive: true),
                        _TrackTile(title: 'Body Scan', duration: '5 MIN'),
                        _TrackTile(title: 'Making Happiness', duration: '3 MIN'),
                        SizedBox(height: 20), // Bottom space
                      ],
                    ),

                    // Content for FEMALE VOICE tab (Placeholder)
                    const Center(
                      child: Text(
                        'Female Voice Tracks Coming Soon...',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // --- End: INSERTED CODE ---
          ],
        ),
      ),
    );
  }
}