import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';
import 'package:vmsmobileapplication/utils/constants/app_asset.dart';
import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class BranchCard extends StatelessWidget {
  final String branchName;
  final String branchAddress;
  final String country;
  final int numberOfStaff;
  final int numberOfMeetingRoom;
  final bool isActive;

  const BranchCard({
    super.key,
    required this.branchName,
    required this.branchAddress,
    required this.country,
    required this.numberOfStaff,
    required this.numberOfMeetingRoom,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 358.w,
      height: 119.h,
      decoration: BoxDecoration(
        color: AppColors.grey,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 0, 0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(AppAssets.branches),
            8.sw,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Branch name
                CustomText(
                  text: branchName,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
                8.sh,
                // Address and country
                Row(
                  children: [
                    CustomText(
                      text: branchAddress,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.black,
                    ),
                    6.sw,
                    CustomText(
                      text: country,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.black,
                    ),
                  ],
                ),
                16.sh,
                // Staff and Meeting Rooms info
                Row(
                  children: [
                    SvgPicture.asset(AppAssets.person),
                    4.sw,
                    CustomText(
                      text: '$numberOfStaff',
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.black,
                    ),
                    8.sw,
                    SvgPicture.asset(AppAssets.active),
                    4.sw,
                    CustomText(
                      text: '$numberOfMeetingRoom',
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: AppColors.black,
                    ),
                    8.sw,
                    // Active/Inactive status
                    Container(
                      decoration: BoxDecoration(
                        color: isActive
                            ? Colors.green.withOpacity(0.1)
                            : Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      child: CustomText(
                        text: isActive ? 'Active' : 'Inactive',
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: isActive ? Colors.green : Colors.red,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
