import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vmsmobileapplication/features/branches/widgets/branches_card.dart';
import 'package:vmsmobileapplication/features/branches/widgets/search_with_filter.dart';
import 'package:vmsmobileapplication/features/meetings/widgets/meeting_details.dart';
import 'package:vmsmobileapplication/features/meetings/widgets/meetings_planning_card.dart';
import 'package:vmsmobileapplication/provider/meetings/meetings_controller.dart';
import 'package:vmsmobileapplication/routes/router.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class MeetingsCard extends StatefulWidget {
  const MeetingsCard({super.key, required this.searchController});

  final TextEditingController searchController;

  @override
  State<MeetingsCard> createState() => _MeetingsCardState();
}

class _MeetingsCardState extends State<MeetingsCard> {
  @override
  void initState() {
    super.initState();

    // Fetch meetings after the first frame
    Future.microtask(() {
      final controller = Provider.of<MeetingsController>(context, listen: false);
      controller.getMeetingsHQ(3); // pass companyId or userId
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<MeetingsController>(context);

    final data = controller.meetingHqResponse?.data;

    return ListView(
      children: [
        BranchesCard(
          total: 'Total Meetings Today',
          active: '${data?.meetingsToday ?? 0}',
          branch: 'Meetings scheduled',
        ),
        16.sh,
        BranchesCard(
          total: 'Ongoing Meetings',
          active: '${data?.activeMeetings ?? 0}',
          branch: 'Active meetings now',
        ),
        16.sh,
        BranchesCard(
          total: 'Most Used Meeting Room',
          active: data?.mostUsedRoom ?? 'N/A',
          branch: 'Most used spot',
        ),
        16.sh,
        SearchWithFilter(searchController: widget.searchController),
        16.sh,
        GestureDetector(
          onTap: () => navigateToPage(context, MeetingDetails()),
          child: const MeetingsPlanningCard(),
        ),
        16.sh,
        const MeetingsPlanningCard(),
        16.sh,
        const MeetingsPlanningCard(),
      ],
    );
  }
}
