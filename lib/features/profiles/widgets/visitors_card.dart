import 'package:flutter/material.dart';
import 'package:vmsmobileapplication/features/branches/widgets/branch_card.dart';
import 'package:vmsmobileapplication/features/branches/widgets/branches_card.dart';
import 'package:vmsmobileapplication/features/branches/widgets/search_with_filter.dart';

import 'package:vmsmobileapplication/features/profiles/widgets/visitor_details.dart';
import 'package:vmsmobileapplication/routes/router.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class VisitorsCard extends StatelessWidget {
  const VisitorsCard({super.key, required this.searchController});

  final TextEditingController searchController;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        BranchesCard(
          total: 'Total Visitors This Week',
          active: '63',
          branch: 'Visitors registered this week',
        ),
        16.sh,
        BranchesCard(
          total: 'Currently On-Premises',
          active: '32',
          branch: 'Current visitors.',
        ),
        16.sh,
        BranchesCard(
          total: 'Frequent Visitors',
          active: 'John Doe',
          branch: 'Top returning visitors this month',
        ),
        16.sh,
        SearchWithFilter(searchController: searchController),
        16.sh,
       
        GestureDetector(
          onTap: () => navigateToPage(context, const VisitorDetails()),
          child: const BranchCard(
            branchName: 'HR Department',
            branchAddress: '5B Osborne Road',
            country: 'Nigeria',
            numberOfStaff: 12,
            numberOfMeetingRoom: 2,
            isActive: true,
          ),
        ),
        16.sh,

        GestureDetector(
          onTap: () => navigateToPage(context, const VisitorDetails()),
          child: const BranchCard(
            branchName: 'Finance Department',
            branchAddress: '3C Lekki Phase 1',
            country: 'Nigeria',
            numberOfStaff: 9,
            numberOfMeetingRoom: 1,
            isActive: true,
          ),
        ),
        16.sh,
      ],
    );
  }
}
