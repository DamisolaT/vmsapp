import 'package:flutter/material.dart';
import 'package:vmsmobileapplication/features/notifications/screens/notification.dart';
import 'package:vmsmobileapplication/routes/router.dart';
import 'package:vmsmobileapplication/utils/constants/app_asset.dart';
import 'package:vmsmobileapplication/utils/constants/colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.title,
    this.onBack,
    required this.showFilterIcon,
    this.showBackButton = true,
    this.showDrawerIcon = false,     
    this.showNotification = false,   
  });

  final String title;
  final VoidCallback? onBack;
  final bool showFilterIcon;
  final bool showBackButton;
  final bool showDrawerIcon;         
  final bool showNotification;       

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      elevation: 0,
      leading: showDrawerIcon
          ? Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.white
            ),
            child: IconButton(
                icon: Icon(Icons.menu, color: Colors.black),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
          )
          : showBackButton
              ? IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: onBack ?? () => Navigator.pop(context),
                )
              : const SizedBox.shrink(),

     
      title: Image.asset(
        AppAssets.logo,
        height: 20,
        width: 83.33,
      ),

      
      actions: [
        if (showNotification)
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () {
              navigateToPage(context,NotificationScreen());
            },
          ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
