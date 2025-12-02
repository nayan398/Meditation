import 'package:flutter/material.dart';
import 'package:new_app/create_account.dart';
import 'package:new_app/welcome.dart';

class Sing extends StatefulWidget {
  const Sing({super.key});

  @override
  State<Sing> createState() => _SingState();
}

class _SingState extends State<Sing> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 30),
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  icon: Icon(
                    Icons.arrow_back_outlined,
                    color: Colors.black,
                    size: 30,
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
              SizedBox(height: 28),
              Center(
                child: Text(
                  'Welcome Back!',
                  style: TextStyle(
                    fontSize: 28,
                    color: Colors.black,
                    fontWeight: FontWeight.w700,
                    fontFamily: "Inter",
                  ),
                ),
              ),

              SizedBox(height: 33),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.zero,
                  backgroundColor:Color(0xFF8E97FD),
                  minimumSize: Size(374,63),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 19, vertical: 10),
                      child: Icon(Icons.facebook, color: Colors.white,size:25,),
                    ),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      child: Text(
                        'CONTINUE WITH FACEBOOK',
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: "HelveticaNeue",
                          fontWeight: FontWeight.w400,
                          letterSpacing:2,

                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 123),
              Center(
                child: TextButton(onPressed: (){
                  //........add korte hobe .........l....
                },
                  style: TextButton.styleFrom(
                    backgroundColor:Colors.white,

                  ),
                    child: Text(
                      "OR LOG IN WITH EMAIL",
                      style: TextStyle(
                        fontSize: 14,
                        fontFamily: "Inter",
                        letterSpacing:2,
                        color:Colors.grey,
                        fontWeight: FontWeight.w700,
                      ),
                    )
                ),
              ),

              SizedBox(height:40),
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  hintText: 'Email address',
                  filled: true,
                  fillColor: Color(0xFFF1F2F6),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              SizedBox(height: 15),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: 'Password',
                  filled: true,
                  fillColor: Color(0xFFF1F2F6),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) =>Welcome()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF8C9EFF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(38),
                  ),

                  padding: EdgeInsets.symmetric(vertical: 24),
                ),

                child: Text('LOG IN',
                    style: TextStyle(
                        fontFamily: "HelveticaNeue",
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        letterSpacing: 2,
                        color: Colors.white
                    )
                ),
              ),
              SizedBox(height:20),
              Center(
                child: TextButton(
                  onPressed: () {
                    // Forgot page add korte hobe .....................
                  },
                  child: Text(
                    'Forgot Password?',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontFamily: "HelveticaNeue",
                      letterSpacing: 1,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              SizedBox(height:30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "ALREADY HAVE AN ACCOUNT? ",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      fontFamily: "HelveticaNeue",
                      fontWeight: FontWeight.w400,
                      letterSpacing: 2,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) =>Create()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                    ),
                    child: Text(
                      "SING UP",
                      style: TextStyle(
                        fontSize: 14,
                        fontFamily: "HelveticaNeue",
                        letterSpacing: 1,
                        color: Color(0xFF8E97FD),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height:10),
            ],
          ),
        ),
      ),
    );
  }
}
