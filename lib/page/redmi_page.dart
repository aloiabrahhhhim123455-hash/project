import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:marquee/marquee.dart';

class redmipage extends StatelessWidget {
  const redmipage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Redmi catogry"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Column(
        children: [
          Container(
            height: 40,
            color: Colors.teal,
            child: Marquee(
              text: ' ... سيتم توفير المنتجات قريبا ',
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              blankSpace: 50,
              velocity: 40,
            ),
          ),
          SizedBox(height: 180),
          Container(
            child: Center(
              child: Lottie.asset(
                'imges/Animation - 1698480476351.json',
                width: 200,
                height: 200,
                repeat: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
