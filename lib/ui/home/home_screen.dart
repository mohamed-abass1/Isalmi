import 'package:flutter/material.dart';
import 'package:muslim/ui/home/tabs/hadith/hadith_tab.dart';
import 'package:muslim/ui/home/tabs/quran/quran_tab.dart';
import 'package:muslim/ui/home/tabs/radio/radio_tab.dart';
import 'package:muslim/ui/home/tabs/sebha/sebha_tab.dart';
import 'package:muslim/ui/home/tabs/time/time_tab.dart';

import '../../utils/app_assets.dart';
import '../../utils/app_colors.dart';
class HomeScreen extends StatefulWidget {
  static const String routeName = "home_screen";

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentTab = 0;

  final List<String> backgrounds = const [
    AppAssets.quranBg,
    AppAssets.hadithBg,
    AppAssets.sebhaBg,
    AppAssets.radioBg,
    AppAssets.timeBg,
  ];

  final List<Widget> screens = [
    QuranTab(),
    const HadithTab(),
    const SebhaTab(),
    RadioTab(),
    const TimeTab(),
  ];

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return Stack(
      fit: StackFit.expand,
      children: [
        _backgroundImage(),
        Scaffold(
          backgroundColor: Colors.transparent,
          bottomNavigationBar: _navBar(),
          body: Column(
            children: [
              SizedBox(
                height: screenSize.height * 0.15,
                child: Center(
                  child: Image.asset("assets/images/Logo.png"),
                ),
              ),
              Expanded(child: screens[currentTab]),
            ],
          ),
        ),
      ],
    );
  }

  Widget _backgroundImage() {
    return Image.asset(
      backgrounds[currentTab],
      fit: BoxFit.cover,
    );
  }

  Widget _navBar() {
    return Theme(
      data: Theme.of(context).copyWith(
        canvasColor: AppColors.primaryColor,
      ),
      child: BottomNavigationBar(
        currentIndex: currentTab,
        onTap: (value) => setState(() => currentTab = value),
        items: const [
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage(AppAssets.iconQuran)),
            label: "Quran",
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage(AppAssets.iconHadith)),
            label: "Hadith",
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage(AppAssets.iconSebha)),
            label: "Sebha",
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage(AppAssets.iconRadio)),
            label: "Radio",
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage(AppAssets.iconTime)),
            label: "Time",
          ),
        ],
      ),
    );
  }
}

