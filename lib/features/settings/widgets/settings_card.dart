import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';
import 'package:vmsmobileapplication/utils/constants/app_asset.dart';
import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class SettingsCard extends StatelessWidget {
  const SettingsCard({
    super.key, required this.title, required this.subtitle,
  });
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double
          .infinity, 
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: AppColors.white,
        
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(
              AppAssets.branches,
              height: 24,
              width: 24,
               
            ),
            16.sw,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: title,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                  const SizedBox(height: 4),
                  CustomText(
                    text:
                        subtitle,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: Colors
                        .grey[700]!, 
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
