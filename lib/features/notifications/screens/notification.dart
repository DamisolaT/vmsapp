import 'package:flutter/material.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/appbar/appbar.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/dialogue_box.dart';

import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';

import 'package:vmsmobileapplication/common/widgets/reuseable/drawer.dart';
import 'package:vmsmobileapplication/features/notifications/widgets/notification_card.dart';

import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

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
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              16.sh,
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.arrow_back),
                  ),
                  16.sw,
                  CustomText(
                    text: 'Notifications',
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                ],
              ),
              32.sh,
              Center(
                child: CustomText(
                  text: 'Today',
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: AppColors.black,
                ),
              ),
              16.sh,
              NotificationCard(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => DialogueBox(
                      title: 'Notification',
                      message: 'Upcoming Meeting Reminder',
                      subtitle:
                          'Your meeting "Weekly Standup" is scheduled for today at 10:00 AM.',
                      subSubtitle: 'Room A-12',
                      icon: Icons.access_time,
                      primaryButtonText: 'Close',
                      onPrimaryPressed: () => Navigator.pop(context),
                      onClose: () => Navigator.pop(context),
                    ),
                  );
                },
              ),
              8.sh,
              NotificationCard(),
              8.sh,
              NotificationCard(),
              8.sh,
              Center(
                child: CustomText(
                  text: 'Yesterday',
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: AppColors.black,
                ),
              ),
              16.sh,
              NotificationCard(),
            ],
          ),
        ),
      ),
    );
  }
}
