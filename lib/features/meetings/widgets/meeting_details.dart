import 'package:flutter/material.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/appbar/appbar.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/button/button.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/drawer.dart';
import 'package:vmsmobileapplication/features/meetings/screens/meetings_screen.dart';
import 'package:vmsmobileapplication/features/meetings/widgets/edit_meeting_details.dart';

import 'package:vmsmobileapplication/features/profiles/widgets/details_card.dart';
import 'package:vmsmobileapplication/routes/router.dart';

import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class MeetingDetails extends StatelessWidget {
  const MeetingDetails({super.key, this.showSaveButton = false});

  final bool showSaveButton;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
           physics: const ClampingScrollPhysics(),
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
                    text: 'Meeting Details',
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.black,
                  ),
                ],
              ),
              16.sh,
              Container(
                width: 358.w,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DetailsCard(icon: Icons.edit, title: 'Quarterly Review'),
                      32.sh,
                      DetailsCard(
                        icon: Icons.meeting_room,
                        title:
                            'Discuss departmental achievements and set objectives for Q2.',
                      ),
                      32.sh,
                      DetailsCard(
                        icon: Icons.calendar_month,
                        title: 'March 12, 2025',
                      ),
                      32.sh,
                      DetailsCard(
                        icon: Icons.lock_clock,
                        title: '10:00 AM - 12:00 PM',
                      ),
                      32.sh,
                      DetailsCard(
                        icon: Icons.location_city,
                        title: 'Board Room',
                      ),
                      32.sh,
                      DetailsCard(icon: Icons.person, title: 'John Doe'),
                      32.sh,
                      DetailsCard(
                        icon: Icons.person_add,
                        title:
                            'John Doe, Jane Smith, Amaka \nEze(External), Tunde Bello, Chinwe\n Nnamdi',
                      ),
                      32.sh,
                      DetailsCard(
                        icon: Icons.person_add,
                        title: 'John Doe, Jane Smith',
                      ),
                      32.sh,
                    ],
                  ),
                ),
              ),
              40.sh,

              AppButton(
                text: 'Edit',
                color: AppColors.brand,
                onPressed: () {
                  navigateToPage(context, EditMeetingDetails());
                },
                textStyle: TextStyle(color: AppColors.white),
              ),

              // Conditionally show Save button
              if (showSaveButton) ...[
                16.sh,
                AppButton(
                  text: 'Save',
                  color: AppColors.app,
                  onPressed: () {
                    navigateToPage(context, MeetingsScreen());
                  },
                  textStyle: TextStyle(color: AppColors.white),
                ),
                20.sh,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
