import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

import 'hadith_item.dart';

class HadithTab extends StatelessWidget {
  const HadithTab({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: CarouselSlider(
          items: List.generate(
            50,
                (index) => HadithItem(index: index + 1),
          ),
          options: CarouselOptions(
            height: size.height * 0.8,
            enlargeCenterPage: true,
          ),
        ),
      ),
    );
  }
}
