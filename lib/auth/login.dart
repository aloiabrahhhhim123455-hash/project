import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:p_r/page/bouttm_nav_bar.dart';

class loginpage extends StatefulWidget {
  const loginpage({super.key});

  @override
  State<loginpage> createState() => _loginpageState();
}

class _loginpageState extends State<loginpage> {
  TextEditingController controllers1 = TextEditingController();
  TextEditingController controllers2 = TextEditingController();
  GlobalKey<FormState> states = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Form(
          key: states,
          child: Column(
            children: [
              SizedBox(height: 10),
              Image.asset(
                "imges/login1.png",
                width: double.infinity,
                height: 250,
              ),
              SizedBox(height: 50),
              Padding(
                padding: const EdgeInsets.only(right: 20, left: 20),
                child: TextFormField(
                  controller: controllers1,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'please enter user name  ';
                    }
                  },
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.teal.shade100,
                    prefixIcon: Icon(Icons.person),
                    hint: Text(
                      "user name",
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        color: Colors.black45,
                        fontSize: 15,
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.teal),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(right: 20, left: 20),
                child: TextFormField(
                  controller: controllers2,
                  // validator: (value) {
                  //   if (value == null || value.isEmpty) {
                  //     return "enter password";
                  //   }
                  // },
                  obscureText: true,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.teal.shade100,
                    prefixIcon: Icon(Icons.lock),
                    hint: Text(
                      "password",
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        color: Colors.black45,
                        fontSize: 15,
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(color: Colors.teal),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 15),
              Container(
                width: 380,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (states.currentState!.validate()) {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (context) => custom_nave()),
                      );
                    }
                  },

                  child: Text("login", style: TextStyle(color: Colors.black)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal.shade100,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(right: 40, left: 40),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(height: 1, color: Colors.teal.shade200),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Text('or'),
                    ),
                    Expanded(
                      child: Container(height: 1, color: Colors.teal.shade200),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  FaIcon(
                    FontAwesomeIcons.facebook,
                    color: Colors.teal.shade200,
                  ),
                  FaIcon(FontAwesomeIcons.google, color: Colors.teal.shade200),
                  FaIcon(
                    FontAwesomeIcons.xTwitter,
                    color: Colors.teal.shade200,
                  ),
                ],
              ),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(width: 100, height: 50),
                  Positioned(
                    top: -586,
                    right: 140,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.teal.shade100,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      width: 50,
                      height: 50,
                    ),
                  ),
                  Positioned(
                    left: 180,
                    top: 50,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.teal.shade100,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      width: 150,
                      height: 130,
                    ),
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
