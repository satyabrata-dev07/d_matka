import 'package:flutter/material.dart';

import 'package:d_matka/core/constants/app_colors.dart';
import 'package:d_matka/core/theme/app_design.dart';
import 'package:d_matka/features/play/presentation/play_options_screen.dart';
import 'package:d_matka/features/play/presentation/widgets/market_search_bar.dart';
import 'package:d_matka/features/play/presentation/widgets/market_tile.dart';
import 'package:d_matka/shared/widgets/app_top_bar.dart';

class AllMarketsScreen extends StatefulWidget {
  const AllMarketsScreen({super.key});

  @override
  State<AllMarketsScreen> createState() => _AllMarketsScreenState();
}

class _AllMarketsScreenState extends State<AllMarketsScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> _markets = [
    {
      "name": "KALINGA DAY",
      "open": true,
      "statusTitle": "Closing In",
      "statusValue": "01:42:15",
    },
    {
      "name": "MILAN DAY",
      "open": true,
      "statusTitle": "Closing In",
      "statusValue": "00:38:42",
    },
    {
      "name": "RAJDHANI DAY",
      "open": true,
      "statusTitle": "Closing In",
      "statusValue": "02:15:08",
    },
    {
      "name": "TIME BAZAR DAY",
      "open": true,
      "statusTitle": "Closing In",
      "statusValue": "00:52:30",
    },
    {
      "name": "MAIN BAZAR DAY",
      "open": false,
      "statusTitle": "Market Time",
      "statusValue": "01:50 PM - 02:50 PM",
    },
    {
      "name": "SRIDEVI DAY",
      "open": true,
      "statusTitle": "Closing In",
      "statusValue": "01:18:11",
    },
    {
      "name": "MADHUR DAY",
      "open": true,
      "statusTitle": "Closing In",
      "statusValue": "00:27:45",
    },
    {
      "name": "SUPREME DAY",
      "open": false,
      "statusTitle": "Market Time",
      "statusValue": "03:10 PM - 04:10 PM",
    },
    {
      "name": "KALYAN DAY",
      "open": true,
      "statusTitle": "Closing In",
      "statusValue": "00:11:26",
    },
    {
      "name": "DISAWAR",
      "open": false,
      "statusTitle": "Market Time",
      "statusValue": "05:00 PM - 06:00 PM",
    },
  ];

  String _searchText = "";

  @override
  Widget build(BuildContext context) {
    final filteredMarkets =
        _markets.where((market) {
          return market["name"].toString().toLowerCase().contains(
            _searchText.toLowerCase(),
          );
        }).toList()..sort((a, b) {
          final aOpen = a["open"] as bool;
          final bOpen = b["open"] as bool;

          if (aOpen == bOpen) {
            return a["name"].toString().compareTo(b["name"].toString());
          }

          return aOpen ? -1 : 1;
        });

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppTopBar(title: "All Markets"),
      body: Padding(
        padding: AppDesign.screenPadding,
        child: Column(
          children: [
            const SizedBox(height: 10),

            MarketSearchBar(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchText = value;
                });
              },
            ),

            Expanded(
              child: filteredMarkets.isEmpty
                  ? const Center(
                      child: Text(
                        "No markets found",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: filteredMarkets.length,
                      itemBuilder: (context, index) {
                        final Map<String, dynamic> market =
                            filteredMarkets[index];

                        return MarketTile(
                          marketName: market["name"],
                          isOpen: market["open"],
                          statusTitle: market["statusTitle"],
                          statusValue: market["statusValue"],
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => PlayOptionsScreen(
                                  marketName: market["name"] as String,
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
