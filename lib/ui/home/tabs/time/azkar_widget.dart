import 'package:flutter/material.dart';

import '../../../../utils/app_assets.dart';
import '../../../../utils/app_colors.dart';
import '../../../../utils/app_styles.dart';
class AzkarWidget extends StatelessWidget {
  const AzkarWidget({super.key, required this.isEvening});

  final bool isEvening;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final boxWidth = size.width * 0.43;
    final boxHeight = size.height * 0.29;

    final imagePath = isEvening
        ? AppAssets.azkarEvining
        : AppAssets.azkarMorning;

    final titleText = isEvening
        ? "أذكار المساء"
        : "أذكار الصباح";

    return GestureDetector(
      onTap: () {
        // TODO: Add navigation to details screen
      },
      child: Container(
        width: boxWidth,
        height: boxHeight,
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.primaryColor,
            width: 2,
          ),
          borderRadius: const BorderRadius.all(Radius.circular(30)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Image.asset(imagePath),
            Text(
              titleText,
              style: AppStyles.bold20white,
            ),
          ],
        ),
      ),
    );
  }
}
