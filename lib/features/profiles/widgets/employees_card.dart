import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:vmsmobileapplication/features/branches/widgets/branches_card.dart';
import 'package:vmsmobileapplication/features/branches/widgets/search_with_filter.dart';
import 'package:vmsmobileapplication/features/profiles/widgets/create_employees_card.dart';

import 'package:vmsmobileapplication/provider/profile/profile_controller.dart';


import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class EmployeesCard extends StatefulWidget {
  const EmployeesCard({super.key, required this.searchController});

  final TextEditingController searchController;

  @override
  State<EmployeesCard> createState() => _EmployeesCardState();
}

class _EmployeesCardState extends State<EmployeesCard> {
  @override
  void initState() {
    super.initState();
    
    Future.microtask(() {
      final controller = Provider.of<ProfileController>(context, listen: false);
      controller.getProfileEmployee();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<ProfileController>(context);

  
    final data = controller.profileEmployeeResponse?.data;
    

    return ListView(
      children: [
        BranchesCard(
          total: 'Total Employees',
          active: '${data?.totalEmployees ?? 0}',
          branch: 'Visitors registered this week: ${data?.numberOfVisits ?? 0}',
        ),
        16.sh,
        BranchesCard(
          total: 'Employees in Meeting',
          active: '${data?.employeesInMeeting ?? 0}',
          branch: 'Employees are active in the system',
        ),
        16.sh,
        BranchesCard(
          total: 'Most Visited Employee',
          active: data?.mostVisitedEmployee ?? 'N/A',
          branch: 'Top returning visitors this month',
        ),
        16.sh,
        SearchWithFilter(searchController: widget.searchController),
        16.sh,

        CreateEmployeesCard()
        // GestureDetector(
        //   onTap: () => navigateToPage(context, const EmployeeDetails()),
        //   child: const BranchCard(
        //     branchName: 'HR Department',
        //     branchAddress: '5B Osborne Road',
        //     country: 'Nigeria',
        //     numberOfStaff: 12,
        //     numberOfMeetingRoom: 2,
        //     isActive: true,
        //   ),
        // ),
        // 16.sh,
        // GestureDetector(
        //   onTap: () => navigateToPage(context, const EmployeeDetails()),
        //   child: const BranchCard(
        //     branchName: 'Finance Department',
        //     branchAddress: '3C Lekki Phase 1',
        //     country: 'Nigeria',
        //     numberOfStaff: 9,
        //     numberOfMeetingRoom: 1,
        //     isActive: true,
        //   ),
        // ),
        // 16.sh,
        // GestureDetector(
        //   onTap: () => navigateToPage(context, const EmployeeDetails()),
        //   child: const BranchCard(
        //     branchName: 'IT Department',
        //     branchAddress: '7A Victoria Island',
        //     country: 'Nigeria',
        //     numberOfStaff: 15,
        //     numberOfMeetingRoom: 3,
        //     isActive: false,
        //   ),
        // ),
      ],
    );
  }
}
