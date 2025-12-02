import 'package:flutter/material.dart';

class Maditatev2 extends StatefulWidget {

  const Maditatev2({super.key});

  @override
  State<Maditatev2> createState() => _Maditatev2State();
}

class _Maditatev2State extends State<Maditatev2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 66),
              // 1. Header Text
              const Text(
                'Meditate',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                  fontFamily: "Inter",
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                'we can learn how to recognize when our minds\nare doing their normal everyday acrobatics.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 20),

              // 2. Categories Row
              const CategoriesRow(),
              const SizedBox(height: 20),

              // 3. Daily Calm Card
              const DailyCalmCard(),
              const SizedBox(height: 25),
              Row(
                children: [
                  Column(mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        height: 210,
                        width: 177,
                        decoration: BoxDecoration(
                            color: Color(0xFF8E97FD),
                            borderRadius:BorderRadius.circular(12)
                        ),
                        child:Column(
                          children: [
                            SizedBox(
                              height: 140,
                              width:164,
                              child:
                              Image.asset('assets/image/first.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(height: 25,),
                            Text(
                              '7 Days of Calm',
                              style: TextStyle(
                                fontSize:18,
                                color: Colors.yellow.shade200,
                                fontWeight: FontWeight.w700,
                                fontFamily: "Inter",
                              ),
                            )
                          ],
                        ),
                      ),
                      SizedBox(height: 20,),

                      Container(
                        height: 167,
                        width: 177,
                        decoration: BoxDecoration(
                            color: Colors.deepOrangeAccent,
                            borderRadius:BorderRadius.circular(10)
                        ),
                        child:Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: 110,
                              width:176,
                              child:  Image.asset('assets/image/third.png'),
                            ),
                            SizedBox(height: 25,),
                            Text(
                              '  Anxiet Release',
                              style: TextStyle(
                                fontSize:18,
                                color: Colors.black87,
                                fontWeight: FontWeight.w700,
                                fontFamily: "Inter",
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 20,),
                  Column(
                    children: [
                      Container(
                        height: 167,
                        width: 177,
                        decoration: BoxDecoration(
                            color: Colors.deepOrange,
                            borderRadius:BorderRadius.circular(10)
                        ),
                        child:Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: 110,
                              width:176,
                              child:
                              Image.asset('assets/image/sec.png'),
                            ),
                            SizedBox(height: 25,),
                            Text(
                              ' Anxiet Release',
                              style: TextStyle(
                                fontSize:18,
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontFamily: "Inter",
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20,),
                      Container(
                        height: 210,
                        width: 177,
                        decoration: BoxDecoration(
                          color: Colors.orangeAccent.shade100,
                          borderRadius:BorderRadius.circular(10),
                        ),
                        child:Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: 146,
                              width:164,
                              child:
                              Image.asset('assets/image/fourth.png'),
                            ),
                            SizedBox(height: 25,),
                            Text(
                              ' 7 Days of Calm',
                              style: TextStyle(
                                fontSize:18,
                                color: Colors.black87,
                                fontWeight: FontWeight.w700,
                                fontFamily: "Inter",
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CategoriesRow extends StatelessWidget {
  const CategoriesRow({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> categories = [
      {'icon': Icons.all_inclusive, 'label': 'All', 'color': Color(0xFF8E97FD),},
      {'icon': Icons.favorite_border, 'label': 'My', 'color': Colors.grey[500]},
      {'icon': Icons.sentiment_dissatisfied, 'label': 'Anxious', 'color': Colors.grey[500]},
      {'icon': Icons.mode_night, 'label': 'Sleep', 'color': Colors.grey[500]},
      {'icon': Icons.child_care, 'label': 'Kids', 'color': Colors.grey[500]},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                  style: const TextStyle(
                      color: Colors.black,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
// 3. Daily Calm Card Widget----------------------------------------------------

class DailyCalmCard extends StatelessWidget {
  const DailyCalmCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 95,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: const LinearGradient(
          colors: [Color(0xFFF9C893), Color(0xFFF07E7B)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Daily Calm',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'APR 30 • PAUSE PRACTICE',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.black54,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            // Right side Play Button
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.black,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const Icon(
                Icons.play_arrow,
                color: Colors.white, // Play icon color
                size: 25,
              ),
            ),
          ],
        ),
      ),

    );

  }
}
