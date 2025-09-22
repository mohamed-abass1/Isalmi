import 'package:flutter/material.dart';
import 'package:muslim/ui/home/tabs/quran/quran_resources.dart';
import 'package:muslim/ui/home/tabs/quran/sura_list_widget.dart';
import 'package:provider/provider.dart';

import '../../../../providers/Most Recently Provider.dart';
import '../../../../utils/app_assets.dart';
import '../../../../utils/app_colors.dart';
import '../../../../utils/app_styles.dart';
import 'details/sura_content.dart';
import 'most_recently_widget.dart';

class QuranTab extends StatefulWidget {
  QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<int> displayedSurahs = List<int>.generate(114, (i) => i);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final provider = Provider.of<MostRecentleyProvider>(context);

    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(size.width * 0.045),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBox(),
            SizedBox(height: size.height * 0.02),
             MostRecentlyWidget(),
            SizedBox(height: size.height * 0.02),
            Text("Suras List", style: AppStyles.bold20white),
            SizedBox(height: size.height * 0.01),
            _buildSurasList(size, provider),
          ],
        ),
      ),
    );
  }

  /// Search Box
  Widget _buildSearchBox() {
    return TextField(
      style: AppStyles.bold20white,
      onChanged: _applyFilter,
      cursorColor: AppColors.primaryColor,
      decoration: InputDecoration(
        prefixIcon: const ImageIcon(
          AssetImage(AppAssets.iconQuran),
          color: AppColors.primaryColor,
        ),
        hintText: "Sura Name",
        hintStyle: AppStyles.bold20white,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.primaryColor,
            width: 2,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.primaryColor,
            width: 2,
          ),
        ),
      ),
    );
  }

  /// Suras List
  Widget _buildSurasList(Size size, MostRecentleyProvider provider) {
    return Expanded(
      child: ListView.separated(
        padding: EdgeInsets.zero,
        itemCount: displayedSurahs.length,
        separatorBuilder: (_, __) => Divider(
          color: AppColors.WhiteColor,
          thickness: 1,
          indent: size.width * 0.17,
          endIndent: size.width * 0.14,
        ),
        itemBuilder: (context, idx) {
          final suraIndex = displayedSurahs[idx];
          return InkWell(
            onTap: () {
              provider.updateMostRecentIndcisList(suraIndex);
              Navigator.pushNamed(
                context,
                SuraContent.routeName,
                arguments: suraIndex,
              );
            },
            child: SuraListWidget(index: suraIndex),
          );
        },
      ),
    );
  }

  /// Filter logic
  void _applyFilter(String input) {
    final query = input.toLowerCase();
    final results = <int>[];

    for (var i = 0; i < QuranResources.arabicQuranSuras.length; i++) {
      final english = QuranResources.englishQuranSurahs[i].toLowerCase();
      final arabic = QuranResources.arabicQuranSuras[i];

      if (english.contains(query) || arabic.contains(input)) {
        results.add(i);
      }
    }

    setState(() => displayedSurahs = results);
  }
}

/*
283
150h
width: 430
height: 932
*/