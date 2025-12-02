import 'package:flutter/material.dart';
import 'package:new_app/welcome.dart';

class Create extends StatefulWidget {
  const Create({super.key});

  @override
  State<Create> createState() => _CreateState();
}

class _CreateState extends State<Create> {
  bool showPassword = false;
  bool agreePolicy = false;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding:EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Back arrow
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  icon: const Icon(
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
              Text(
                "Create your account",
                style: TextStyle(
                  fontSize: 28,
                  fontFamily: "Inter",
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),

              SizedBox(height:33),
              ElevatedButton.icon(
                onPressed: () {
                  //facebook add korte hobe ..........
                },
                icon:Icon(
                    Icons.facebook,
                    color: Colors.white,
                  size: 30,
                ),
                label:
                Text(
                  "Continue with Facebook",
                  style: TextStyle(
                      color: Colors.white,
                      fontFamily: "HelveticaNeue",
                      fontWeight: FontWeight.w700,
                      letterSpacing:2,
                      fontSize: 14,
                  ),
                ),

                style: ElevatedButton.styleFrom(
                  backgroundColor:Color(0xFF5C6BC0),
                  minimumSize:Size(double.infinity, 63),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(38),
                  ),
                ),
              ),
              SizedBox(height:20),

              ElevatedButton(
                onPressed: () {
                  //google add korte hobe ....................
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor:Colors.white,
                  minimumSize:Size(double.infinity, 63),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(38),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset("assets/image/google.png", height: 26),
                    SizedBox(width:45),
                    Text(
                      "Continue with Google",
                      style: TextStyle(
                        color: Colors.black,
                        fontFamily: "HelveticaNeue",
                        fontWeight: FontWeight.w700,
                        letterSpacing:2,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height:40),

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

              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  hintText: "Name",
                  suffixIcon:Icon(Icons.check, color: Colors.green),
                  filled: true,
                  fillColor:Color(0xFFF6F6F6),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 20),

              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: "Email",
                  suffixIcon: Icon(Icons.check, color: Colors.green),
                  filled: true,
                  fillColor: Color(0xFFF6F6F6),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height:20),


              TextField(
                controller: passwordController,
                obscureText: !showPassword,
                decoration: InputDecoration(
                  hintText: "Password",
                  filled: true,
                  fillColor: Color(0xFFF6F6F6),
                  suffixIcon: IconButton(
                    icon: Icon(
                      showPassword
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        showPassword = !showPassword;
                      });
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              SizedBox(height: 25),

              Row(
                children: [
                  Checkbox(
                    value: agreePolicy,
                    onChanged: (value) {
                      setState(() {
                        agreePolicy = value ?? false;
                      });
                    },
                  ),
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        text: "I have read the ",
                        style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                        ),
                        children: [
                          TextSpan(
                            text: "Privacy Policy",
                            style: TextStyle(
                              color: Colors.blueAccent,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 32),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) =>Welcome()),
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
                  "GET STARTED",
                  style: TextStyle(
                    fontSize: 14,
                    fontFamily: "HelveticaNeue",
                    letterSpacing: 2,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),

              SizedBox(height:85),
            ],
          ),
        ),
      ),
    );
  }
}