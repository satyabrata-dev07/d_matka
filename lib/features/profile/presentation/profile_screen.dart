import 'package:flutter/material.dart';

import 'package:d_matka/core/constants/app_colors.dart';
import 'package:d_matka/core/theme/app_design.dart';
import 'package:d_matka/features/profile/presentation/widgets/profile_header.dart';
import 'package:d_matka/features/profile/presentation/widgets/profile_menu_tile.dart';
import 'package:d_matka/shared/widgets/app_bottom_nav_bar.dart';
import 'package:d_matka/shared/widgets/app_top_bar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppTopBar(title: "Profile"),
      bottomNavigationBar: const AppBottomNavBar(currentIndex: 3),

      body: SingleChildScrollView(
        padding: AppDesign.screenPadding,
        child: Column(
          children: [
            AppDesign.gap20,

            const ProfileHeader(name: "Satya Brata"),

            AppDesign.gap20,

            ProfileMenuTile(
              icon: Icons.history_rounded,
              title: "Bet History",
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Bet History coming soon")),
                );
              },
            ),

            ProfileMenuTile(
              icon: Icons.support_agent_rounded,
              title: "Contact Support",
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Contact Support coming soon")),
                );
              },
            ),

            ProfileMenuTile(
              icon: Icons.lock_outline_rounded,
              title: "Change Password",
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Change Password coming soon")),
                );
              },
            ),

            ProfileMenuTile(
              icon: Icons.logout_rounded,
              iconColor: Colors.red,
              title: "Logout",
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Logout coming soon")),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
