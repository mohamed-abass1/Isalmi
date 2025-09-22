import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';

import '../home/home_screen.dart';
class OnBoardingScreen extends StatelessWidget {
  static const String routeName = "on_boarding_screen";

  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      pages: _buildPages(),
      onDone: () => Navigator.popAndPushNamed(context, HomeScreen.routeName),
      onSkip: () => Navigator.of(context).pushReplacementNamed('/home'),
      next: const Text("Next", style: _buttonTextStyle),
      back: const Text("Back", style: _buttonTextStyle),
      done: const Text("Finish", style: _doneTextStyle),
      showBackButton: true,
      showSkipButton: false,
      dotsDecorator: _dotsDecorator(),
      globalBackgroundColor: const Color(0xFF202020),
    );
  }

  // ---------- Helpers ----------
  static const TextStyle _buttonTextStyle =
  TextStyle(fontSize: 18, color: Color(0xffE2BE7F));

  static const TextStyle _doneTextStyle =
  TextStyle(fontWeight: FontWeight.w600, color: Color(0xffE2BE7F));

  static DotsDecorator _dotsDecorator() {
    return DotsDecorator(
      color: Colors.grey,
      size: const Size(8, 8),
      activeColor: const Color(0xffE2BE7F),
      activeSize: const Size(16, 8),
      activeShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
    );
  }

  static List<PageViewModel> _buildPages() {
    return [
      _page(
        image: "assets/images/Group 41.png",
        title: "Welcome To Islami App",
      ),
      _page(
        image: "assets/images/kabba.png",
        title: "Welcome To Islami App",
        subtitle: "We Are Very Excited To Have You In Our Community",
      ),
      _page(
        image: "assets/images/welcome.png",
        title: "Reading the Quran",
        subtitle: "Read, and your Lord is the Most Generous",
      ),
      _page(
        image: "assets/images/bearish.png",
        title: "Bearish",
        subtitle: "Praise the name of your Lord, the Most High",
      ),
      _page(
        image: "assets/images/radio.png",
        title: "Holy Quran Radio",
        subtitle:
        "You can listen to the Holy Quran Radio through the application for free and easily",
      ),
    ];
  }

  static PageViewModel _page({
    required String image,
    required String title,
    String? subtitle,
  }) {
    return PageViewModel(
      titleWidget: const SizedBox(),
      bodyWidget: Column(
        children: [
          const SizedBox(height: 10),
          Image.asset("assets/images/Logo.png", height: 170),
          const SizedBox(height: 40),
          Image.asset(image, width: double.infinity, height: 300),
          const SizedBox(height: 30),
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xffE2BE7F),
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 30),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xffE2BE7F),
              ),
            ),
          ],
        ],
      ),
      decoration: const PageDecoration(pageColor: Color(0xFF202020)),
    );
  }
}
