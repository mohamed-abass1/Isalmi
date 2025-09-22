import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../models/Hadith Model.dart';
import '../../../../utils/app_assets.dart';
import '../../../../utils/app_colors.dart';
import '../../../../utils/app_styles.dart';

class HadithItem extends StatefulWidget {
  int index;

  HadithItem({required this.index});

  @override
  State<HadithItem> createState() => _HadithItemState();
}

class _HadithItemState extends State<HadithItem> {
  HadithModel? hadith;

  @override
  void initState() {
    super.initState();
    readHadithData(widget.index);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(25),
      ),
      child: hadith == null
          ? const Center(
        child: CircularProgressIndicator(
          color: AppColors.bgBlackColor,
        ),
      )
          : Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Image.asset(AppAssets.mosqueBlackImage),
          Column(
            children: [
              Row(
                children: [
                  Image.asset(AppAssets.leftHadithCorner),
                  Expanded(
                    child: Text(
                      hadith?.title ?? "",
                      style: AppStyles.bold20Black,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Image.asset(AppAssets.rightHadithCorner),
                ],
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              ),
              SizedBox(height: size.height * 0.016),
              Expanded(
                child: SingleChildScrollView(
                  child: Text(
                    hadith?.content ?? "",
                    style: AppStyles.bold20Black,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> readHadithData(int index) async {
    final fileContent =
    await rootBundle.loadString("assets/files/Hadeeth/h$index.txt");

    final title = fileContent.substring(0, fileContent.indexOf('\n'));
    final contnet = fileContent.substring(fileContent.indexOf('\n') + 1);

    hadith = HadithModel(title: title, content: contnet);
    setState(() {});
  }
}
