import 'package:flutter/material.dart';
import 'package:p_r/page/catogry_page.dart';
import 'package:p_r/page/fivoret.dart';
import 'package:p_r/page/home_page.dart';
import 'package:p_r/page/profile.dart';

class custom_nave extends StatefulWidget {
  const custom_nave({super.key});

  @override
  State<custom_nave> createState() => _custom_naveState();
}

class _custom_naveState extends State<custom_nave> {
  int current = 0;
  List<Widget> page = [home_page(), cardpage(), FavoritePage(), profilepage()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.teal,
        unselectedItemColor: Colors.black,
        selectedItemColor: Colors.white,
        currentIndex: current,
        unselectedFontSize: 14,
        selectedFontSize: 16,
        onTap: (value) {
          setState(() {});
          current = value;
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.card_giftcard),
            label: "categry",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "favorit"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "profile"),
        ],
      ),
      body: page[current],
    );
  }
}
