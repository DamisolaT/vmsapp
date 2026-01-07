import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';
import 'package:vmsmobileapplication/utils/constants/app_asset.dart';
import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class BranchesCard extends StatelessWidget {
  const BranchesCard({
    super.key, required this.total, required this.active, required this.branch,
  });
  final String total;
  final String active;
  final String  branch;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 358.w,
    
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.grey, width: 2),
        color: AppColors.white,
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 18.5, 0, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SvgPicture.asset(AppAssets.branches),
                8.sw,
                CustomText(
                  text: total,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.black,
                ),
              ],
            ),
            16.sh,
            CustomText(
              text: active,
              fontSize: 32,
              fontWeight: FontWeight.w700,
              color: AppColors.black,
            ),
            8.sh,
            CustomText(
              text: branch,
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Color(0x80000000),
            ),
            8.sh,
          ],
        ),
      ),
    );
  }
}
