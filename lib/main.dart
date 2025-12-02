import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:new_app/registration.dart';
import 'package:new_app/sleep.dart';
main() {
  runApp(MyApp());

}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Registration(),
    debugShowCheckedModeBanner: false,

    );
  }
}

