import 'package:flutter/material.dart';


import 'package:vmsmobileapplication/common/widgets/reuseable/appbar/appbar.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';

import 'package:vmsmobileapplication/common/widgets/reuseable/drawer.dart';
import 'package:vmsmobileapplication/features/settings/widgets/settings_card.dart';


import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: AppColors.white,
      drawer: Drawer(backgroundColor: AppColors.white, child: DrawerList()),
      appBar: CustomAppBar(
        title: '',
        showFilterIcon: false,
        showBackButton: false,
        showDrawerIcon: true,
        showNotification: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                16.sh,
                CustomText(
                  text: 'Settings',
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: AppColors.black,
                ),
                16.sh,
                SettingsCard(title: 'Organization Details', subtitle: 'Update your organization’s information to ensure accurate records.',),
                16.sh,
                SettingsCard(title: 'Admin Profile', subtitle: 'Manage your personal details for a seamless admin experience.',),
                16.sh,
                SettingsCard(title: 'Change Password', subtitle: 'Set a new password for your account.',),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

