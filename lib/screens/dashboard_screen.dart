import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import '../widgets/chemical_card.dart';
import '../widgets/stat_card.dart';
import 'chemical_detail_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final chemicals = MockData.getChemicals();
    final monthlyUsage = MockData.getMonthlyUsage();

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Argho'),
            Text(
              'Dashboard',
              style: TextStyle(
                  fontSize: 12,
                  color: AppTheme.gray500,
                  fontWeight: FontWeight.normal),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Stats Cards
              StatCard(
                title: 'Total Chemicals',
                value: '${MockData.getTotalChemicals()}',
                subtitle: 'Active items',
                icon: Icons.science,
                iconBgColor: AppTheme.blue100,
                iconColor: AppTheme.blue600,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: StatCard(
                      title: 'Low Stock',
                      value: '${MockData.getLowStockCount()}',
                      icon: Icons.warning_amber,
                      iconBgColor: AppTheme.amber100,
                      iconColor: AppTheme.amber600,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatCard(
                      title: 'Monthly Usage',
                      value: '${MockData.getMonthlyUsageTotal().toInt()}',
                      subtitle: 'kg used',
                      icon: Icons.trending_down,
                      iconBgColor: AppTheme.purple100,
                      iconColor: AppTheme.purple600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Usage Chart
              const Text(
                'Monthly Usage',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.gray900,
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    height: 200,
                    child: BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        maxY: 150,
                        barTouchData: BarTouchData(enabled: false),
                        titlesData: FlTitlesData(
                          show: true,
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                if (value.toInt() >= 0 &&
                                    value.toInt() < monthlyUsage.length) {
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 8),
                                    child: Text(
                                      monthlyUsage[value.toInt()].month,
                                      style: const TextStyle(
                                          fontSize: 10,
                                          color: AppTheme.gray600),
                                    ),
                                  );
                                }
                                return const Text('');
                              },
                            ),
                          ),
                          leftTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false)),
                          topTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false)),
                          rightTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false)),
                        ),
                        gridData: const FlGridData(show: false),
                        borderData: FlBorderData(show: false),
                        barGroups: monthlyUsage
                            .asMap()
                            .entries
                            .map(
                              (entry) => BarChartGroupData(
                                x: entry.key,
                                barRods: [
                                  BarChartRodData(
                                    toY: entry.value.usage,
                                    color: AppTheme.blue600,
                                    width: 16,
                                    borderRadius: const BorderRadius.vertical(
                                        top: Radius.circular(4)),
                                  ),
                                ],
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Recent Chemicals
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Recent Chemicals',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.gray900,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text('View All'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ...chemicals.take(3).map(
                    (chemical) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: ChemicalCard(
                        chemical: chemical,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ChemicalDetailScreen(chemical: chemical),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
