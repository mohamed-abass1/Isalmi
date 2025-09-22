import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

import '../../../../../utils/app_assets.dart';
import '../../../../../utils/app_colors.dart';
import '../../../../../utils/app_styles.dart';
import '../quran_resources.dart';

class SouraDetailsScreen extends StatefulWidget {
  static const String routeName = "SouraDetailsScreen";

  SouraDetailsScreen({super.key});

  @override
  State<SouraDetailsScreen> createState() => _SouraDetailsScreenState();
}

class _SouraDetailsScreenState extends State<SouraDetailsScreen> {
  List<String> verses = [];
  late int suraIndex;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final args = ModalRoute.of(context)?.settings.arguments;
      if (args is int) {
        suraIndex = args;
        loadSuraDetails(suraIndex);
      } else {
        suraIndex = 0;
      }
      _initialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          QuranResources.englishQuranSurahs[suraIndex],
          style: AppStyles.bold20Primary,
        ),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: width * 0.040),
        color: AppColors.blackColor,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(AppAssets.leftSuraIcon),
                Text(
                  QuranResources.arabicQuranSuras[suraIndex],
                  style: AppStyles.bold20Primary.copyWith(fontSize: 24),
                ),
                Image.asset(AppAssets.rightSuraIcon),
              ],
            ),
            Expanded(
              child: verses.isEmpty
                  ? const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryColor,
                ),
              )
                  : ListView.builder(
                itemCount: verses.length,
                itemBuilder: (context, verseIdx) {
                  return Text(
                    verses[verseIdx],
                    style: AppStyles.bold20Primary,
                    textAlign: TextAlign.center,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> loadSuraDetails(int index) async {
    String fileContent =
    await rootBundle.loadString("assets/files/Suras/${index + 1}.txt");
    var suraLines = fileContent.trim().split('\n');

    // لو عايز تطبع كل آية لوحدها
    for (var line in suraLines) {
      print(line);
    }

    if (!mounted) return;
    setState(() {
      verses = suraLines;
    });
  }
}
/*

width: 430
height: 932
*/