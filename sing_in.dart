import 'package:flutter/material.dart';

class SecondScreen extends StatefulWidget {
  const SecondScreen({super.key});

  @override
  State<SecondScreen> createState() => _SecondScreenState();
}

class _SecondScreenState extends State<SecondScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(


      body: Center(
        child: ElevatedButton(onPressed: (){Navigator.pop(context);
          },
            child:Text("Back to the first screen"),
        ),
      ),

    );
  }
}
