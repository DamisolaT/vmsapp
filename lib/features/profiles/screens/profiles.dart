import 'package:flutter/material.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/appbar/appbar.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';

import 'package:vmsmobileapplication/common/widgets/reuseable/drawer.dart';
import 'package:vmsmobileapplication/features/profiles/widgets/employees_form.dart';
import 'package:vmsmobileapplication/features/profiles/widgets/admins_card.dart';
import 'package:vmsmobileapplication/features/profiles/widgets/employees_card.dart';
import 'package:vmsmobileapplication/features/profiles/widgets/visitors_card.dart';
import 'package:vmsmobileapplication/routes/router.dart';
import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class ProfilesScreen extends StatefulWidget {
  const ProfilesScreen({super.key});

  @override
  State<ProfilesScreen> createState() => _ProfilesScreenState();
}

class _ProfilesScreenState extends State<ProfilesScreen> {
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
            navigateToPage(context, EmployeesForm());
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
                  text: 'Profiles',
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
                      Tab(text: 'Employees'),
                      Tab(text: 'Visitors'),
                      Tab(text: 'Admins'),
                    ],
                  ),
                ),
                16.sh,
                Expanded(
                  child: TabBarView(
                    children: [
                      EmployeesCard(searchController: searchController),
                      VisitorsCard(searchController: searchController),
                       AdminsCard(searchController: searchController),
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
