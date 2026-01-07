import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:vmsmobileapplication/common/widgets/reuseable/appbar/appbar.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';
import 'package:vmsmobileapplication/features/dashboard/widgets/dashboard_bar_chart.dart';
import 'package:vmsmobileapplication/features/dashboard/widgets/dashboard_card.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/drawer.dart';
import 'package:vmsmobileapplication/provider/dashboad/dashboard_controller.dart';

import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
void initState() {
  super.initState();

  // Call the API as soon as the screen loads
  Future.microtask(() {
    final dashboardController =
        Provider.of<DashboardController>(context, listen: false);
    dashboardController.getDashBoard("1");
  });
}

  
  
  @override
  Widget build(BuildContext context) {
     final dashboardController = Provider.of<DashboardController>(context);
    final dashboardData = dashboardController.dashboardResponse?.data;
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
          physics: const ClampingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              16.sh,
              CustomText(
                text: 'Dashboard',
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: AppColors.black,
              ),
              16.sh,
             // ✅ Dashboard cards using real API data
                          GridView(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              childAspectRatio: 0.9,
                            ),
                            children: [
                              DashboardCard(
                                icon: Icons.group,
                                title: 'Total Meetings',
                                bigText:
                                    dashboardData?.totalMeetings?.toString() ??
                                        '0',
                                subText: 'All meetings recorded',
                              ),
                              DashboardCard(
                                icon: Icons.pending_actions,
                                title: 'Past Meetings',
                                bigText: dashboardData?.pastMeetingsInMonth
                                        ?.toString() ??
                                    '0',
                                subText: 'Meetings in past month',
                              ),
                              DashboardCard(
                                icon: Icons.calendar_month,
                                title: 'Upcoming Meetings',
                                bigText: dashboardData?.totalUpcomingMeetings
                                        ?.toString() ??
                                    '0',
                                subText: 'Scheduled meetings ahead',
                              ),
                              DashboardCard(
                                icon: Icons.timer,
                                title: 'Average Duration',
                                bigText:
                                    '${dashboardData?.averageMeetingDuration?.toStringAsFixed(1) ?? '0'} min',
                                subText: 'Average meeting length',
                              ),
                              DashboardCard(
                                icon: Icons.trending_up,
                                title: 'Attendance Rate',
                                bigText:
                                    '${dashboardData?.attendanceRate?.toStringAsFixed(1) ?? '0'}%',
                                subText: 'Attendance performance',
                              ),
                              DashboardCard(
                                icon: Icons.access_time,
                                title: 'Peak Meeting Time',
                                bigText: dashboardData?.peakMeetingTime ?? 'N/A',
                                subText: 'Most active meeting time',
                              ),
                            ],
                          ),

              16.sh,
              const DashboardBarChart(title: 'Meetings'),
              16.sh,
              const DashboardBarChart(title: 'Visitors'),
              16.sh,
            ],
          ),
        ),
      ),
    );
  }
}
