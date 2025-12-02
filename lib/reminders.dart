import 'package:flutter/material.dart';
import 'package:new_app/home.dart';

class Reminder extends StatefulWidget {
  const Reminder({super.key});

  @override
  State<Reminder> createState() => _ReminderState();
}

class _ReminderState extends State<Reminder> {
  TimeOfDay selectedTime = const TimeOfDay(hour: 11, minute: 30);
  List<String> days = ['SU', 'M', 'T', 'W', 'TH', 'F', 'S'];
  List<bool> selectedDays = [true, false, false, false, true, true, true];

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );
    if (picked != null && picked != selectedTime) {
      setState(() {
        selectedTime = picked;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height:82),

              Text(
                "What time would you\nlike to meditate?",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                  fontFamily: "Inter",
                ),
              ),

              SizedBox(height:15),

              Text(
                "Any time you can choose but We recommend\nfirst thing in the morning.",
                style: TextStyle(
                  fontSize:16,
                  color: Colors.grey,
                  height:1.5,
                  fontWeight: FontWeight.w300,
                  fontFamily: "HelveticaNeu",
                ),
              ),

              SizedBox(height: 30),


              GestureDetector(
                onTap: () => _selectTime(context),
                child: Container(
                  width: double.infinity,
                  padding:EdgeInsets.symmetric(vertical:50,),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    "${selectedTime.hourOfPeriod.toString().padLeft(2, '0')}:${selectedTime.minute.toString().padLeft(2, '0')} ${selectedTime.period == DayPeriod.am ? "AM" : "PM"}",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w400,
                      fontFamily: "HelveticaNeue",
                      color: Colors.black,
                      letterSpacing:1,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 40),

              Text(
                "Which day would you\nlike to meditate?",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                  fontFamily: "Inter",
                ),
              ),

              SizedBox(height:15),

              Text(
                "Everyday is best, but we recommend picking\nat least five.",
                style: TextStyle(
                  fontSize:16,
                  color: Colors.grey,
                  height:1.5,
                  fontWeight: FontWeight.w300,
                  fontFamily: "HelveticaNeu",
                ),
              ),

              SizedBox(height: 40),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(days.length, (index) {
                  bool isSelected = selectedDays[index];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedDays[index] = !selectedDays[index];
                      });
                    },
                    child: CircleAvatar(
                      radius: 22,
                      backgroundColor:
                      isSelected ? Colors.black : Colors.grey.shade100,
                      child: Text(
                        days[index],
                        style: TextStyle(
                          color: isSelected ? Colors.grey.shade100: Colors.black,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          fontFamily: "HelveticaNeue"
                        ),
                      ),
                    ),
                  );
                }),
              ),

              SizedBox(height: 60),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) =>Home()),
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
                  "SAVE",
                  style: TextStyle(
                    fontSize: 14,
                    fontFamily: "HelveticaNeue",
                    letterSpacing: 2,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),

              SizedBox(height:20),

              Center(
                child: TextButton(
                  onPressed: () {
                    //add korte hobe .........
                  },
                  child: Text(
                    "NO THANKS",
                    style: TextStyle(
                      fontSize: 14,
                      fontFamily: "HelveticaNeue",
                      letterSpacing: 2,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}