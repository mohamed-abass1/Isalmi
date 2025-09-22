import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../../utils/app_assets.dart';
import '../../../../utils/app_colors.dart';
import '../../../../utils/app_styles.dart';
class CustomMediaPlayerButton extends StatelessWidget {
  const CustomMediaPlayerButton({
    super.key,
    required this.sheikhName,
    required this.isPlaying,
    required this.isMuted,
  });

  final String sheikhName;
  final bool isPlaying;
  final bool isMuted;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: screenHeight * 0.15,
        color: AppColors.primaryColor,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Align(
              alignment: Alignment.bottomLeft,
              child: Image.asset(
                isPlaying ? AppAssets.soudWave : AppAssets.mosqueBlackImage,
              ),
            ),
            Positioned(
              top: screenHeight * 0.015,
              left: 0,
              right: 0,
              child: Text(
                sheikhName,
                textAlign: TextAlign.center,
                style: AppStyles.bold20Black,
              ),
            ),
            Positioned(
              bottom: screenHeight * 0.025,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _iconBtn(
                    onTap: () {
                      // TODO: toggle play/pause
                    },
                    asset: isPlaying
                        ? AppAssets.pauseIcon
                        : AppAssets.playIcon,
                  ),
                  const SizedBox(width: 20),
                  _iconBtn(
                    onTap: () {
                      // TODO: toggle mute/unmute
                    },
                    asset: isMuted
                        ? AppAssets.speakerOf
                        : AppAssets.speakerOn,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _iconBtn({required VoidCallback onTap, required String asset}) {
    return IconButton(
      onPressed: onTap,
      icon: ImageIcon(AssetImage(asset)),
      iconSize: 36,
      color: AppColors.blackColor,
    );
  }
}
