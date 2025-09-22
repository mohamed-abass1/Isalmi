import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../utils/app_assets.dart';
import '../../../../utils/app_styles.dart';
class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int tasbeehCounter = 1;
  int currentZikrIndex = 0;
  double rotationAngle = 0;

  final List<String> azkarList = [
    "سبحان الله",
    "الحمد لله",
    "لا إله إلا الله",
    "الله أكبر",
    "لا حول ولا قوة إلا بالله",
    "أستغفر الله",
    "سبحان الله وبحمده",
    "سبحان الله العظيم",
    "اللهم صلِّ وسلم \nعلى نبينا محمد",
  ];

  void _handleSebhaTap() {
    HapticFeedback.mediumImpact();
    setState(() {
      final isLastCount = tasbeehCounter >= 33;
      if (isLastCount) {
        tasbeehCounter = 1;
        rotationAngle = 0;
        currentZikrIndex =
            (currentZikrIndex + 1) % azkarList.length;
      } else {
        tasbeehCounter += 1;
        rotationAngle += 0.03;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final height = screenSize.height;
    final width = screenSize.width;

    return Column(
      children: [
        SizedBox(height: height * 0.02),
        Text(
          "سَبِّحِ اسْمَ رَبِّكَ الأعلى",
          style: AppStyles.bold24White.copyWith(fontSize: 36),
        ),
        SizedBox(height: height * 0.02),
        Image.asset(AppAssets.SebhaHead),
        GestureDetector(
          onTap: _handleSebhaTap,
          child: Stack(
            alignment: Alignment.center,
            children: [
              AnimatedRotation(
                turns: rotationAngle,
                duration: const Duration(milliseconds: 400),
                child: Image.asset(AppAssets.SebhaBody),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    azkarList[currentZikrIndex],
                    textAlign: TextAlign.center,
                    style: AppStyles.bold24White.copyWith(fontSize: 28),
                  ),
                  SizedBox(height: height * 0.02),
                  Text(
                    "$tasbeehCounter",
                    style: AppStyles.bold24White.copyWith(fontSize: 28),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
