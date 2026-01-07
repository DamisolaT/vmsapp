import 'package:flutter/material.dart';

import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';
import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';


class DashboardCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String bigText;
  final String subText;
  final double bigTextSize;

  const DashboardCard({
    super.key,
    required this.icon,
    required this.title,
    required this.bigText,
    required this.subText,
    this.bigTextSize = 17.0, 
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4.29),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.red),
              const SizedBox(width: 4),
              Expanded(
                child: CustomText(
                  text: title,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                  maxLines: 2,
                  textOverflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          30.sh,
         // Spacer(),
          CustomText(
            text: bigText,
            fontSize: bigTextSize,
            fontWeight: FontWeight.bold,
            color: AppColors.black,
            maxLines: null,
          ),
          8.sh,
          //Spacer(),
          CustomText(
            text: subText,
            fontSize: 10,
            fontWeight: FontWeight.w400,
            color: AppColors.black,
            maxLines: 3,
            textOverflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
