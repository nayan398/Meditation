import 'package:flutter/material.dart';
import 'package:new_app/reminders.dart';

class Topic extends StatefulWidget {
  const Topic({super.key});

  @override
  State<Topic> createState() => _TopicState();
}

class _TopicState extends State<Topic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 76,),
                Text(
                  'What Brings you',
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      fontFamily: "Inter",
                  ),
                ),
                Text(
                  'to Silent Moon?',
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w300,
                      fontFamily: "HelveticaNeue",
                  ),
                ),

                SizedBox(height: 10,),

                Text(
                  'choose a topic to focuse on:',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w300,
                      color: Colors.grey,
                      fontFamily: "HelveticaNeue",
                  ),
                ),

                SizedBox(height: 30,),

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
                            height: 146,
                            width:164,
                            child:
                            Image.asset('assets/image/first.png'),
                          ),
                          Text(
                            'Reduce Stress',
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 110,
                              width:176,
                              child:  Image.asset('assets/image/third.png'),
                            ),
                            Text(
                              '  Increase  \n  Happiness',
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 110,
                              width:176,
                              child:
                              Image.asset('assets/image/sec.png'),
                            ),
                            Text(
                              '  Improve\n  Performance',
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 146,
                              width:164,
                              child:
                              Image.asset('assets/image/fourth.png'),
                            ),
                            Text(
                              '  Reduce \n  Anxiety',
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

                SizedBox(height: 20,),
                Row(
                  children: [
                    Column(mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          height: 210,
                          width: 177,
                          decoration: BoxDecoration(
                              color: Colors.lightGreen.shade600,
                              borderRadius:BorderRadius.circular(10)
                          ),
                          child:Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 146,
                              width:164,
                              child:
                              Image.asset('assets/image/five.png'),
                            ),
                            Text(
                              '  Personal \n  Growth',
                              style: TextStyle(
                                fontSize:18,
                                color: Colors.orangeAccent.shade100,
                                fontWeight: FontWeight.w700,
                                fontFamily: "Inter",
                              ),
                            ),
                          ],
                          ),
                        ),

                        SizedBox(height: 20,),

                        Container(
                          height: 167,
                          width: 177,
                          decoration: BoxDecoration(
                              color: Color(0xFF8E97FD),
                              borderRadius:BorderRadius.circular(10)
                          ),
                          child:Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 110,
                              width:176,
                              child:
                              Image.asset('assets/image/first.png'),
                            ),
                            Text(
                              '  Reduce\n  Stress ',
                              style: TextStyle(
                                fontSize:18,
                                color: Colors.yellow.shade200,
                                fontWeight: FontWeight.w700,
                                fontFamily: "Inter",
                              ),
                            ),
                          ],),),
                      ],
                    ),
                    SizedBox(width: 20,),
                    Column(
                      children: [
                        Container(
                          height: 167,
                          width: 177,
                          decoration: BoxDecoration(
                              color: Colors.black54,
                              borderRadius:BorderRadius.circular(10)
                          ),
                          child:Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 110,
                              width:176,
                              child:
                              Image.asset('assets/image/six.png'),
                            ),
                            SizedBox(height: 10,),
                            Text(
                              '   Better Sleep',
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
                              color: Colors.pinkAccent.shade100,
                              borderRadius:BorderRadius.circular(12)
                          ),
                          child:Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                          SizedBox(
                            height: 146,
                            width:164,
                            child:
                            Image.asset('assets/image/home2.png'),
                          ),
                          SizedBox(height: 10,),
                          Text(
                            '   Reduce Stress',
                            style: TextStyle(
                              fontSize:18,
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontFamily: "Inter",
                            ),
                          )
                        ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 6,),
                Container(
                  alignment: Alignment.centerRight,
                  child:
                  TextButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Reminder(),));
                  },
                      child:
                      Text(
                        'Next',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black
                        ),
                      )
                  ),
                ),
              ],)
        ),
      ),
      ),
    );
  }
}