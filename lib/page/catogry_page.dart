import 'package:flutter/material.dart';
import 'package:p_r/model/catogry_page_list.dart';
import 'package:p_r/page/lt_catogry.dart';
import 'package:p_r/page/redmi_page.dart';
import 'package:p_r/page/samsing_catogry_page.dart';
import 'package:p_r/page/Apple_catogry_page.dart';

class cardpage extends StatefulWidget {
  const cardpage({super.key});
  @override
  State<cardpage> createState() => _cardpageState();
}

class _cardpageState extends State<cardpage> {
  List<Widget> catgory_page = [
    Applepage(),
    Samsingpage(),
    ltpage(),
    redmipage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("type of prodects"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ListView.builder(
              shrinkWrap: true,
              physics: ScrollPhysics(),
              itemCount: catogry.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 5, left: 5, top: 2),
                  child: InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => catgory_page[index],
                        ),
                      );
                    },
                    child: Container(
                      height: 200,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(
                          image: AssetImage(catogry[index].urlimg),
                          fit: BoxFit.cover,
                          colorFilter: ColorFilter.mode(
                            Colors.black.withOpacity(0.4),
                            BlendMode.darken,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
