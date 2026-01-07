import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';
import 'package:vmsmobileapplication/features/branches/screen/branches_screen.dart';
import 'package:vmsmobileapplication/features/dashboard/screen/dashboard_sceen.dart';
import 'package:vmsmobileapplication/features/dashboard/widgets/dashboard_item.dart';
import 'package:vmsmobileapplication/features/meetings/screens/meetings_screen.dart';
import 'package:vmsmobileapplication/features/profiles/screens/profiles.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/dialogue_box.dart';
import 'package:vmsmobileapplication/features/settings/screens/settings_screen.dart';
import 'package:vmsmobileapplication/routes/router.dart';
import 'package:vmsmobileapplication/utils/constants/app_asset.dart';
import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class DrawerList extends StatelessWidget {
  const DrawerList({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: ListView(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(AppAssets.logo),
              Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                child: Center(child: SvgPicture.asset(AppAssets.cancelSvg)),
              ),
            ],
          ),
          16.sh,
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
            child: Container(
              width: 138.w,
              height: 40.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32),
                color: const Color(0x4DAB0E1E),
                border: Border.all(color: AppColors.grey, width: 2),
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: [
                      SvgPicture.asset(AppAssets.personallSvg),
                      8.sw,
                      CustomText(
                        text: 'Super Admin',
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: AppColors.black,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          24.sh,
          DashboardItem(
            title: 'Dashboard',
            icon: AppAssets.dashboard,
            onTap: () => navigateToPage(context, const DashboardScreen()),
          ),
          8.sh,
          DashboardItem(
            title: 'Branches',
            icon: AppAssets.branches,
            onTap: () => navigateToPage(context, const BranchesScreen()),
          ),
          8.sh,
          DashboardItem(
            title: 'Profiles',
            icon: AppAssets.profile,
            onTap: () => navigateToPage(context, const ProfilesScreen()),
          ),
          8.sh,
          DashboardItem(
            title: 'Meetings',
            icon: AppAssets.meetings,
            onTap: () => navigateToPage(context, const MeetingsScreen()),
          ),
          8.sh,
          DashboardItem(
            title: 'Settings',
            icon: AppAssets.settings,
            onTap: () => navigateToPage(context, const SettingsScreen()),
          ),
          154.sh,
          DashboardItem(
            title: 'Logout',
            icon: AppAssets.logout,
            onTap: () {
              showDialog(
                context: context,
                builder: (_) => DialogueBox(
                  title: "Logout",
                  message: "Are you sure you want to logout?",
                  onClose: () => Navigator.pop(context),
                  primaryButtonText: "Logout",
                  onPrimaryPressed: () {
                    Navigator.pop(context);
                  },
                  secondaryButtonText: "Cancel",
                  onSecondaryPressed: () => Navigator.pop(context),
                ),
              );
            },
          ),

          16.sh,
          DashboardItem(
            title: 'Kayode Gegele\nkayode.gegele@verraki.com',
            icon: AppAssets.profile,
          ),
        ],
      ),
    );
  }
}
