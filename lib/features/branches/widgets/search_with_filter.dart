import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vmsmobileapplication/features/branches/widgets/search.dart';
import 'package:vmsmobileapplication/utils/constants/app_asset.dart';
import 'package:vmsmobileapplication/utils/constants/colors.dart';
import 'package:vmsmobileapplication/utils/extensions/layout_extensions.dart';

class SearchWithFilter extends StatelessWidget {
  const SearchWithFilter({
    super.key,
    required this.searchController,
  });

  final TextEditingController searchController;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SearchBarWidget(
          controller: searchController,
          onChanged: (value) {
            debugPrint('Search text: $value');
          },
        ),
        8.sw,
        Expanded(
          child: Container(
            height: 48.h,
            width: 48.w,
            decoration: BoxDecoration(color: AppColors.white),
            child: Center(
              child: SvgPicture.asset(
                AppAssets.filter,
                width: 20,
                height: 17.76,
              ),
            ),
          ),
        ),
      ],
    );
  }
}