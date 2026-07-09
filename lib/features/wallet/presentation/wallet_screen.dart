import 'package:flutter/material.dart';

import 'package:d_matka/core/constants/app_colors.dart';
import 'package:d_matka/core/theme/app_design.dart';
import 'package:d_matka/features/wallet/presentation/widgets/balance_card.dart';
import 'package:d_matka/features/wallet/presentation/widgets/wallet_action_button.dart';
import 'package:d_matka/shared/widgets/app_bottom_nav_bar.dart';
import 'package:d_matka/shared/widgets/app_top_bar.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppTopBar(title: "Wallet"),
      bottomNavigationBar: const AppBottomNavBar(currentIndex: 2),

      body: SingleChildScrollView(
        padding: AppDesign.screenPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppDesign.gap20,

            const BalanceCard(points: 12540),

            AppDesign.gap20,

            Row(
              children: [
                WalletActionButton(
                  icon: Icons.add_circle_outline_rounded,
                  title: "Add Points",
                  color: Colors.green,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Add Points coming soon")),
                    );
                  },
                ),

                const SizedBox(width: 12),

                WalletActionButton(
                  icon: Icons.account_balance_wallet_outlined,
                  title: "Withdraw",
                  color: Colors.red,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Withdraw coming soon")),
                    );
                  },
                ),
              ],
            ),

            AppDesign.gap24,

            Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppDesign.cardRadius),
              child: InkWell(
                borderRadius: BorderRadius.circular(AppDesign.cardRadius),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Transaction History coming soon"),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 18,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppDesign.cardRadius),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.history_rounded, color: Colors.black87),

                      SizedBox(width: 14),

                      Expanded(
                        child: Text(
                          "Transaction History",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      Icon(Icons.chevron_right_rounded, color: Colors.grey),
                    ],
                  ),
                ),
              ),
            ),

            AppDesign.gap20,
          ],
        ),
      ),
    );
  }
}
