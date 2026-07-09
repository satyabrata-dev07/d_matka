import 'package:flutter/material.dart';

import 'package:d_matka/core/constants/app_colors.dart';
import 'package:d_matka/core/theme/app_design.dart';
import 'package:d_matka/features/results/presentation/widgets/result_card.dart';
import 'package:d_matka/features/results/presentation/widgets/result_search_bar.dart';
import 'package:d_matka/shared/widgets/app_top_bar.dart';
import 'package:d_matka/shared/widgets/app_bottom_nav_bar.dart';

class ResultsScreen extends StatefulWidget {
  const ResultsScreen({super.key});

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> _results = [
    {"market": "KALINGA DAY", "active": true, "result": "248-44-590"},
    {"market": "MILAN DAY", "active": true, "result": "126-9-***"},
    {"market": "RAJDHANI DAY", "active": true, "result": "389-07-124"},
    {"market": "TIME BAZAR DAY", "active": true, "result": "***-**-***"},
    {"market": "KALYAN DAY", "active": true, "result": "580-39-117"},
    {"market": "MADHUR DAY", "active": true, "result": "129-24-130"},
    {"market": "SRIDEVI DAY", "active": true, "result": "459-81-678"},
    {"market": "MAIN BAZAR DAY", "active": false, "result": "248-44-590"},
    {"market": "SUPREME DAY", "active": false, "result": "689-36-448"},
    {"market": "DISAWAR", "active": false, "result": "589-27-359"},
  ];

  String _searchText = "";

  @override
  Widget build(BuildContext context) {
    final filteredResults =
        _results.where((result) {
          return result["market"].toString().toLowerCase().contains(
            _searchText.toLowerCase(),
          );
        }).toList()..sort((a, b) {
          final aActive = a["active"] == true;
          final bActive = b["active"] == true;

          if (aActive == bActive) {
            return a["market"].toString().compareTo(b["market"].toString());
          }

          return aActive ? -1 : 1;
        });

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: const AppTopBar(title: "Results"),
      bottomNavigationBar: const AppBottomNavBar(currentIndex: 1),
      body: Padding(
        padding: AppDesign.screenPadding,
        child: Column(
          children: [
            const SizedBox(height: 10),

            ResultSearchBar(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchText = value;
                });
              },
            ),

            const SizedBox(height: 16),

            Expanded(
              child: filteredResults.isEmpty
                  ? const Center(
                      child: Text(
                        "No results found",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: filteredResults.length,
                      itemBuilder: (context, index) {
                        final result = filteredResults[index];

                        return ResultCard(
                          marketName: result["market"],
                          isActive: result["active"],
                          result: result["result"],
                          onTap: () {
                            // Result history screen later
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
