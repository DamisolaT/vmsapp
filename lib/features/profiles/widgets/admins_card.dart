import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vmsmobileapplication/features/branches/widgets/branch_card.dart';
import 'package:vmsmobileapplication/features/branches/widgets/branches_card.dart';
import 'package:vmsmobileapplication/features/branches/widgets/search_with_filter.dart';
import 'package:vmsmobileapplication/features/profiles/widgets/admin_details.dart';
import 'package:vmsmobileapplication/provider/profile/profile_controller.dart';
import 'package:vmsmobileapplication/routes/router.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class AdminsCard extends StatefulWidget {
  const AdminsCard({super.key, required this.searchController});

  final TextEditingController searchController;

  @override
  State<AdminsCard> createState() => _AdminsCardState();
}

class _AdminsCardState extends State<AdminsCard> {
  @override
  void initState() {
    super.initState();

    // ✅ Delay API call until after the widget has built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final profileController = Provider.of<ProfileController>(context, listen: false);
      profileController.getProfileAdmin();
    });
  }

  @override
  Widget build(BuildContext context) {
    final profileController = Provider.of<ProfileController>(context);
    final adminData = profileController.profileAdminResponse?.data;

   

    return ListView(
      children: [
        BranchesCard(
          total: 'Total Admins',
          active: '${adminData?.totalAdmin ?? 0}',
          branch: 'Admins have system access',
        ),
        16.sh,
        BranchesCard(
          total: 'Actively in meetings',
          active: '${adminData?.adminInMeetings ?? 0}',
          branch: 'Users currently in meetings',
        ),
        16.sh,
        BranchesCard(
          total: 'Most Visited Admin',
          active: adminData?.mostVisitedAdmin ?? 'N/A',
          branch: '${adminData?.numberOfVisits ?? 0} total visits',
        ),
        16.sh,
        SearchWithFilter(searchController: widget.searchController),
        16.sh,
        GestureDetector(
          onTap: () => navigateToPage(context, const AdminDetails()),
          child: const BranchCard(
            branchName: 'HR Department',
            branchAddress: '5B Osborne Road',
            country: 'Nigeria',
            numberOfStaff: 12,
            numberOfMeetingRoom: 2,
            isActive: true,
          ),
        ),
      ],
    );
  }
}
