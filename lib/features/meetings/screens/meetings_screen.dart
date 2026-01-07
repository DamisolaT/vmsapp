import 'package:flutter/material.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/appbar/appbar.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';

import 'package:vmsmobileapplication/common/widgets/reuseable/drawer.dart';
import 'package:vmsmobileapplication/features/meetings/widgets/meeting_schedule_form.dart';
import 'package:vmsmobileapplication/features/meetings/widgets/meetings_card.dart';
import 'package:vmsmobileapplication/routes/router.dart';


import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class MeetingsScreen extends StatefulWidget {
  const MeetingsScreen({super.key});

  @override
  State<MeetingsScreen> createState() => _MeetingsScreenState();
}

class _MeetingsScreenState extends State<MeetingsScreen> {
  final TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        
        backgroundColor: AppColors.white,
        drawer: Drawer(backgroundColor: AppColors.white, child: DrawerList()),
        appBar: CustomAppBar(
          title: '',
          showFilterIcon: false,
          showBackButton: false,
          showDrawerIcon: true,
          showNotification: true,
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: const Color(0xFFC00010),
          shape: const CircleBorder(),
          onPressed: () {
            navigateToPage(context, MeetingScheduleForm());
          },
          child: const Icon(Icons.add, color: Colors.white),
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                16.sh,
                CustomText(
                  text: 'Meetings',
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: AppColors.black,
                ),
                16.sh,
                Container(
                  width: 358.w,
                  height: 65.h,
                  decoration: BoxDecoration(color: Color(0x0D0E1E0D)),
                  child: TabBar(
                    labelColor: AppColors.black,
                    unselectedLabelColor: Colors.grey,
                    indicatorColor: Color(0xFFC00010),
                    tabs: [
                      Tab(text: 'Verraki HQ',),
                      Tab(text: 'Abuja Branch'),
                      Tab(text: 'Lagos Mainland Office'),
                    ],
                  ),
                ),
                16.sh,
                Expanded(
                  child: TabBarView(
                    children: [
                      MeetingsCard(searchController: searchController),
                      MeetingsCard(searchController: searchController),
                      MeetingsCard(searchController: searchController),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
