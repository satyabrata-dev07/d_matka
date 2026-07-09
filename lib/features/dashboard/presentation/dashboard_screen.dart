import 'package:flutter/material.dart';

import 'package:d_matka/core/constants/app_colors.dart';
import 'package:d_matka/core/theme/app_design.dart';
import 'package:d_matka/features/dashboard/presentation/widgets/market_card.dart';
import 'package:d_matka/features/dashboard/presentation/widgets/result_card.dart';
import 'package:d_matka/features/dashboard/presentation/widgets/status_banner.dart';
import 'package:d_matka/features/dashboard/presentation/widgets/wallet_card.dart';
import 'package:d_matka/shared/widgets/app_bottom_nav_bar.dart';
import 'package:d_matka/shared/widgets/app_top_bar.dart';
import 'package:d_matka/features/play/presentation/all_markets_screen.dart';
import 'package:d_matka/features/results/presentation/results_screen.dart';
import 'package:d_matka/features/wallet/presentation/wallet_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppTopBar(title: "Dashboard"),
      bottomNavigationBar: const AppBottomNavBar(currentIndex: 0),
      body: SingleChildScrollView(
        padding: AppDesign.screenPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppDesign.gap16,

            const StatusBanner(message: "All Markets Running Normally"),

            AppDesign.gap16,

            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const WalletScreen()),
                );
              },
              child: const WalletCard(points: 12540),
            ),

            AppDesign.gap16,

            // Active Markets Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Active Markets",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AllMarketsScreen(),
                      ),
                    );
                  },
                  child: const Text("View All >"),
                ),
              ],
            ),

            AppDesign.gap16,

            MarketCard(marketName: "KALINGA DAY", isOpen: true, onTap: () {}),

            AppDesign.gap16,

            MarketCard(marketName: "MILAN DAY", isOpen: true, onTap: () {}),

            AppDesign.gap16,

            MarketCard(marketName: "RAJDHANI DAY", isOpen: true, onTap: () {}),

            AppDesign.gap16,

            // Latest Results Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Latest Results",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ResultsScreen()),
                    );
                  },
                  child: const Text("View All >"),
                ),
              ],
            ),

            AppDesign.gap16,

            const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ResultCard(
                  marketName: "KALINGA DAY",
                  openPanna: "547",
                  jodi: "26",
                  closePanna: "790",
                ),

                SizedBox(width: 10),

                ResultCard(
                  marketName: "MILAN DAY",
                  openPanna: "378",
                  jodi: "14",
                  closePanna: "269",
                ),

                SizedBox(width: 10),

                ResultCard(
                  marketName: "RAJDHANI DAY",
                  openPanna: "126",
                  jodi: "57",
                  closePanna: "589",
                ),
              ],
            ),

            AppDesign.gap20,
          ],
        ),
      ),
    );
  }
}
