import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../../providers/Most Recently Provider.dart';
import '../../../../../utils/app_assets.dart';
import '../../../../../utils/app_colors.dart';
import '../../../../../utils/app_styles.dart';
import '../quran_resources.dart';

class SuraContent extends StatefulWidget {
  static const String routeName = "SuraContent";
  const SuraContent({super.key});

  @override
  State<SuraContent> createState() => _SuraContentState();
}

class _SuraContentState extends State<SuraContent> {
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
      } else {
        // fallback if no argument passed — يمكنك تغيير السلوك هنا حسب الحاجة
        suraIndex = 0;
      }
      loadSuraContent(suraIndex);
      _initialized = true;
    }
  }

  @override
  void dispose() {
    // من الأفضل استخدام listen: false في dispose
    try {
      Provider.of<MostRecentleyProvider>(context, listen: false)
          .refreshMostRecentList();
    } catch (_) {
      // تجاهل أي استثناء لو الـ Provider مش موجود لسبب ما
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    Provider.of<MostRecentleyProvider>(context);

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
                  final verseText = verses[verseIdx];
                  return Container(
                    margin:
                    EdgeInsets.symmetric(vertical: height * 0.005),
                    padding:
                    EdgeInsets.symmetric(vertical: height * 0.01),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.primaryColor),
                      borderRadius: BorderRadius.circular(16),
                      color: AppColors.blackColor,
                    ),
                    child: Text(
                      "$verseText [${verseIdx + 1}]",
                      textDirection: TextDirection.rtl,
                      style: AppStyles.bold20Primary,
                      textAlign: TextAlign.center,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> loadSuraContent(int index) async {
    final suraContent =
    await rootBundle.loadString("assets/files/Suras/${index + 1}.txt");
    final suraLines = suraContent.trim().split('\n');
    if (!mounted) return;
    setState(() {
      verses = suraLines;
    });
  }
}
