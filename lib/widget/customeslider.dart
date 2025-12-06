import 'package:flutter/material.dart';
import 'package:flutter_carousel_widget/flutter_carousel_widget.dart';
import 'package:p_r/model/carsel_model.dart';

class fluttre_curser_slider extends StatelessWidget {
  const fluttre_curser_slider({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10, left: 10),
      child: FlutterCarousel.builder(
        itemCount: dummcurcerl.length,
        itemBuilder: (context, index, realIndex) {
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.grey,
            ),
            clipBehavior: Clip.hardEdge,
            height: 120,
            width: double.infinity,
            child: Image.asset(dummcurcerl[index].imgurl, fit: BoxFit.fill),
          );
        },
        options: FlutterCarouselOptions(
          height: 250,
          showIndicator: false,
          autoPlay: true,
        ),
      ),
    );
  }
}
