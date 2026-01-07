import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:vmsmobileapplication/common/widgets/reuseable/appbar/appbar.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/text/text.dart';
import 'package:vmsmobileapplication/features/branches/widgets/branch_card.dart';

import 'package:vmsmobileapplication/features/branches/widgets/branches_card.dart';

import 'package:vmsmobileapplication/features/branches/widgets/search_with_filter.dart';
import 'package:vmsmobileapplication/common/widgets/reuseable/drawer.dart';
import 'package:vmsmobileapplication/provider/branches/branches_controller.dart';



import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class BranchesScreen extends StatefulWidget {
  const BranchesScreen({super.key});

  @override
  State<BranchesScreen> createState() => _BranchesScreenState();
}

class _BranchesScreenState extends State<BranchesScreen> {
  final TextEditingController searchController = TextEditingController();
    @override
void initState() {
  super.initState();

  // Call the API as soon as the screen loads
  Future.microtask(() {
    final branchesController =
        Provider.of<BranchesController>(context, listen: false);
    branchesController.getBranches("1");
  });
}
  @override
  Widget build(BuildContext context) {
    final branchesController = Provider.of<BranchesController>(context);
    final dashboardData = branchesController.branchesResponse?.data;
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
      floatingActionButton: FloatingActionButton(
          backgroundColor: const Color(0xFFC00010),
          shape: const CircleBorder(),
          onPressed: () {
           
          },
          child: const Icon(Icons.add, color: Colors.white),
        ),
      body: SafeArea(
        child: SingleChildScrollView(
           physics: const ClampingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                16.sh,
                CustomText(
                  text: 'Branches',
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: AppColors.black,
                ),
                16.sh,
                // ✅ Summary Cards
                    BranchesCard(
                      total: 'Total Branches',
                      active: '${dashboardData?.totalBranches ?? 0}',
                      branch: 'Registered branches',
                    ),
                    16.sh,
                    BranchesCard(
                      total: 'Active Branches',
                      active: '${dashboardData?.activeBranches ?? 0}',
                      branch: 'Currently receiving visitors',
                    ),
                    16.sh,
                    BranchesCard(
                      total: 'Branch with Most Visitors Today',
                      active: dashboardData?.mostVisitedBranch ?? 'N/A',
                      branch: 'Branch with highest traffic',
                    ),
                16.sh,
                SearchWithFilter(searchController: searchController),
                16.sh,
              BranchCard(
            branchName: 'Finance Department',
            branchAddress: '3C Lekki Phase 1',
            country: 'Nigeria',
            numberOfStaff: 9,
            numberOfMeetingRoom: 1,
            isActive: true,
          ),
                16.sh,
            BranchCard(
            branchName: 'Finance Department',
            branchAddress: '3C Lekki Phase 1',
            country: 'Nigeria',
            numberOfStaff: 9,
            numberOfMeetingRoom: 1,
            isActive: true,
          ),
                16.sh,
               BranchCard(
            branchName: 'Finance Department',
            branchAddress: '3C Lekki Phase 1',
            country: 'Nigeria',
            numberOfStaff: 9,
            numberOfMeetingRoom: 1,
            isActive: true,
          ),
              
          
              ],
            ),
          ),
        ),
      ),
    );
  }
}



