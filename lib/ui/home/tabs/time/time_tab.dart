import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:muslim/ui/home/tabs/time/prayer_time.dart';

import '../../../../utils/app_assets.dart';
import '../../../../utils/app_colors.dart';
import '../../../../utils/app_styles.dart';
import 'azkar_widget.dart';

class TimeTab extends StatelessWidget {
  const TimeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final width = screenSize.width;
    final height = screenSize.height;

    final prayerTimes = <PrayerTime>[
      PrayerTime(name: "Fajr", time: "04:30", period: "AM"),
      PrayerTime(name: "Dhuhr", time: "01:01", period: "PM"),
      PrayerTime(name: "Asr", time: "04:38", period: "PM"),
      PrayerTime(name: "Maghrib", time: "07:57", period: "PM"),
      PrayerTime(name: "Isha", time: "09:37", period: "PM"),
    ];

    Widget _buildDateColumn(String top, String bottom) {
      return Column(
        children: [
          Text(top, style: AppStyles.bold16White),
          Text(bottom, style: AppStyles.bold16White),
        ],
      );
    }

    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.02,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              clipBehavior: Clip.antiAlias,
              width: double.infinity,
              height: height * 0.32,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32),
                color: AppColors.primaryDarkColor,
                image: const DecorationImage(
                  image: AssetImage(AppAssets.prayBg),
                  fit: BoxFit.cover,
                ),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildDateColumn("16 jul,", "2024"),
                      Column(
                        children: [
                          Text("Pray Time", style: AppStyles.bold20Black),
                          Text("Tuesday", style: AppStyles.bold20Black),
                        ],
                      ),
                      _buildDateColumn("9 Muh,", "1446"),
                    ],
                  ),
                  SizedBox(height: height * 0.02),
                  CarouselSlider.builder(
                    itemCount: prayerTimes.length,
                    options: CarouselOptions(
                      height: height * 0.18,
                      enlargeCenterPage: true,
                      enableInfiniteScroll: true,
                      viewportFraction: 0.3,
                    ),
                    itemBuilder: (context, index, _) {
                      final prayer = prayerTimes[index];
                      return Container(
                        width: width * 0.3,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(32),
                          color: Colors.black.withOpacity(0.5),
                          image: const DecorationImage(
                            image: AssetImage(AppAssets.prayTimeBg),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              prayer.name,
                              style: AppStyles.bold16White2.copyWith(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              prayer.time,
                              style: AppStyles.bold16White2.copyWith(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              prayer.period,
                              style: AppStyles.bold16White.copyWith(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        SizedBox(width: width * 0.25),
                        Text("Next Pray-", style: AppStyles.bold20Black),
                        const SizedBox(width: 6),
                        Text("02:32", style: AppStyles.bold20Black),
                        SizedBox(width: width * 0.1),
                        IconButton(
                          onPressed: () {},
                          icon: const ImageIcon(
                            AssetImage(AppAssets.speakerOf),
                          ),
                          color: AppColors.blackColor,
                          iconSize: 30,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: height * 0.02),
            Text(
              "Azker",
              style: AppStyles.bold20white.copyWith(fontSize: 24),
            ),
            SizedBox(height: height * 0.02),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                AzkarWidget(isEvening: true),
                AzkarWidget(isEvening: false),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
/*

width: 430
height: 932
*/