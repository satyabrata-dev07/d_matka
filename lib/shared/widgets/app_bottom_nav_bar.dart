import 'package:flutter/material.dart';

import 'package:d_matka/core/constants/app_colors.dart';
import 'package:d_matka/features/dashboard/presentation/dashboard_screen.dart';
import 'package:d_matka/features/play/presentation/all_markets_screen.dart';
import 'package:d_matka/features/results/presentation/results_screen.dart';
import 'package:d_matka/features/wallet/presentation/wallet_screen.dart';
import 'package:d_matka/features/profile/presentation/profile_screen.dart';

class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;

  const AppBottomNavBar({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        Container(
          height: 85,
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 20,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: Row(
            children: [
              /// Dashboard
              Expanded(
                child: _NavItem(
                  icon: Icons.home_rounded,
                  label: "Dashboard",
                  selected: currentIndex == 0,
                  onTap: () {
                    if (currentIndex != 0) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DashboardScreen(),
                        ),
                      );
                    }
                  },
                ),
              ),

              /// Results
              Expanded(
                child: _NavItem(
                  icon: Icons.emoji_events_rounded,
                  label: "Results",
                  selected: currentIndex == 1,
                  onTap: () {
                    if (currentIndex != 1) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ResultsScreen(),
                        ),
                      );
                    }
                  },
                ),
              ),

              /// Space for Floating Button
              const SizedBox(width: 70),

              /// Wallet
              Expanded(
                child: _NavItem(
                  icon: Icons.wallet_rounded,
                  label: "Wallet",
                  selected: currentIndex == 2,
                  onTap: () {
                    if (currentIndex != 2) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const WalletScreen()),
                      );
                    }
                  },
                ),
              ),

              /// Profile
              Expanded(
                child: _NavItem(
                  icon: Icons.person_rounded,
                  label: "Profile",
                  selected: currentIndex == 3,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ProfileScreen()),
                    );
                  },
                ),
              ),
            ],
          ),
        ),

        /// Floating Play Button
        Positioned(
          top: -18,
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AllMarketsScreen()),
              );
            },
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.35),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: const Icon(
                Icons.play_arrow_rounded,
                color: Colors.white,
                size: 34,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : Colors.grey;

    return InkWell(
      borderRadius: BorderRadius.circular(28),
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color),

          const SizedBox(height: 4),

          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
