import 'package:flutter/material.dart';
import 'package:muslim/ui/home/tabs/quran/quran_resources.dart';
import 'package:provider/provider.dart';

import '../../../../providers/Most Recently Provider.dart';
import '../../../../utils/app_assets.dart';
import '../../../../utils/app_colors.dart';
import '../../../../utils/app_styles.dart';
import 'details/sura_content.dart';

class MostRecentlyWidget extends StatefulWidget {
  MostRecentlyWidget({super.key});

  @override
  State<MostRecentlyWidget> createState() => _MostRecentlyWidgetState();
}

class _MostRecentlyWidgetState extends State<MostRecentlyWidget> {
  late MostRecentleyProvider provider;

  @override
  void initState() {
    super.initState();
    // Refresh list after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.refreshMostRecentList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    provider = Provider.of<MostRecentleyProvider>(context);

    if (provider.mostRenctelyIndices.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Most Recently", style: AppStyles.bold20white),
        SizedBox(height: size.height * 0.01),
        SizedBox(
          height: size.height * 0.18,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: provider.mostRenctelyIndices.length,
            separatorBuilder: (_, __) => SizedBox(width: size.width * 0.02),
            itemBuilder: (context, index) {
              final suraIndex = provider.mostRenctelyIndices[index];
              return _buildSuraCard(suraIndex, size);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSuraCard(int suraIndex, Size size) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context,
          SuraContent.routeName,
          arguments: suraIndex,
        );
      },
      child: Container(
        height: size.height * 0.16,
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: size.height * 0.02,
                horizontal: size.width * 0.03,
              ),
              child: _buildSuraInfo(suraIndex),
            ),
            Image.asset(AppAssets.mostRecently),
          ],
        ),
      ),
    );
  }

  Widget _buildSuraInfo(int suraIndex) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          QuranResources.englishQuranSurahs[suraIndex],
          style: AppStyles.bold24Black,
        ),
        Text(
          QuranResources.arabicQuranSuras[suraIndex],
          style: AppStyles.bold24Black,
        ),
        Text(
          "${QuranResources.AyaNumber[suraIndex]} Verses",
          style: AppStyles.bold14Black,
        ),
      ],
    );
  }
}
