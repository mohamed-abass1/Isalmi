import 'package:flutter/material.dart';
import 'package:muslim/ui/home/tabs/quran/quran_resources.dart';

import '../../../../utils/app_assets.dart';
import '../../../../utils/app_styles.dart';

class SuraListWidget extends StatelessWidget {
  const SuraListWidget({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: size.height * 0.005),
      child: Row(
        children: [
          _buildIndexCircle(),
          SizedBox(width: size.width * 0.02),
          _buildSuraInfo(),
          const Spacer(),
          _buildArabicName(),
        ],
      ),
    );
  }

  Widget _buildIndexCircle() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Image.asset(AppAssets.vectorImage),
        Text(
          '${index + 1}',
          style: AppStyles.bold20white.copyWith(fontSize: 16),
        ),
      ],
    );
  }

  Widget _buildSuraInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          QuranResources.englishQuranSurahs[index],
          style: AppStyles.bold24White,
        ),
        Text(
          QuranResources.AyaNumber[index],
          style: AppStyles.bold14White,
        ),
      ],
    );
  }

  Widget _buildArabicName() {
    return Text(
      QuranResources.arabicQuranSuras[index],
      style: AppStyles.bold20white,
    );
  }
}

/*
283
150h
width: 430
height: 932
*/