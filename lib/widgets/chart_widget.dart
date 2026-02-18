import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../models/expense_model.dart';
import '../utils/theme.dart';

class SpendingPieChart extends StatefulWidget {
  final List<ExpenseModel> expenses;

  const SpendingPieChart({super.key, required this.expenses});

  @override
  State<SpendingPieChart> createState() => _SpendingPieChartState();
}

class _SpendingPieChartState extends State<SpendingPieChart> {
  int _touchedIndex = -1;

  Map<String, double> get _categoryTotals {
    final Map<String, double> totals = <String, double>{};
    for (final ExpenseModel expense in widget.expenses) {
      totals[expense.category] = (totals[expense.category] ?? 0) + expense.amount;
    }
    return totals;
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, double> totals = _categoryTotals;
    if (totals.isEmpty) {
      return const SizedBox(
        height: 160,
        child: Center(child: Text('No spending data')),
      );
    }

    final List<MapEntry<String, double>> entries = totals.entries.toList();
    final double totalAmount = totals.values.fold(0, (a, b) => a + b);

    return Row(
      children: [
        Expanded(
          flex: 3,
          child: SizedBox(
            height: 180,
            child: PieChart(
              PieChartData(
                centerSpaceRadius: 36,
                sectionsSpace: 2,
                borderData: FlBorderData(show: false),
                pieTouchData: PieTouchData(
                  touchCallback: (_, response) {
                    setState(() {
                      _touchedIndex =
                          response?.touchedSection?.touchedSectionIndex ?? -1;
                    });
                  },
                ),
                sections: List<PieChartSectionData>.generate(entries.length, (i) {
                  final bool touched = i == _touchedIndex;
                  final Color color =
                      categoryColors[entries[i].key] ?? kPrimaryColor;
                  final double percentage = entries[i].value * 100 / totalAmount;
                  return PieChartSectionData(
                    value: entries[i].value,
                    color: color,
                    radius: touched ? 58 : 50,
                    title: touched ? '${percentage.toStringAsFixed(0)}%' : '',
                    titleStyle: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
        Expanded(
          flex: 2,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: entries.map((entry) {
              final Color color = categoryColors[entry.key] ?? kPrimaryColor;
              final double percentage = entry.value * 100 / totalAmount;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration:
                          BoxDecoration(color: color, shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        entry.key,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: kTextSecondary, fontSize: 11),
                      ),
                    ),
                    Text(
                      '${percentage.toStringAsFixed(0)}%',
                      style: const TextStyle(
                        color: kTextPrimary,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class SpendingBarChart extends StatelessWidget {
  final List<ExpenseModel> expenses;

  const SpendingBarChart({super.key, required this.expenses});

  Map<String, double> get _categoryTotals {
    final Map<String, double> totals = <String, double>{};
    for (final ExpenseModel expense in expenses) {
      totals[expense.category] = (totals[expense.category] ?? 0) + expense.amount;
    }
    return totals;
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, double> totals = _categoryTotals;
    if (totals.isEmpty) {
      return const SizedBox(
        height: 220,
        child: Center(child: Text('No spending data')),
      );
    }

    final List<MapEntry<String, double>> entries = totals.entries.toList();
    final double maxValue = totals.values.reduce((a, b) => a > b ? a : b);

    return SizedBox(
      height: 240,
      child: BarChart(
        BarChartData(
          maxY: maxValue * 1.2,
          alignment: BarChartAlignment.spaceAround,
          borderData: FlBorderData(show: false),
          gridData: FlGridData(
            drawVerticalLine: false,
            getDrawingHorizontalLine: (_) =>
                FlLine(color: kDividerColor, strokeWidth: 1),
          ),
          barTouchData: BarTouchData(
            touchTooltipData: BarTouchTooltipData(
              getTooltipColor: (_) => kCardColor,
              getTooltipItem: (_, _, rod, _) => BarTooltipItem(
                '\u20B9 ${rod.toY.toStringAsFixed(0)}',
                const TextStyle(
                  color: kTextPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles:
                const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 46,
                getTitlesWidget: (value, _) => Text(
                  value == 0 ? '' : '\u20B9 ${(value / 1000).toStringAsFixed(0)}k',
                  style: const TextStyle(color: kTextSecondary, fontSize: 10),
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, _) {
                  final int index = value.toInt();
                  if (index < 0 || index >= entries.length) {
                    return const SizedBox.shrink();
                  }
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Icon(
                      categoryIcons[entries[index].key] ?? Icons.category_rounded,
                      size: 16,
                      color: categoryColors[entries[index].key] ?? kPrimaryColor,
                    ),
                  );
                },
              ),
            ),
          ),
          barGroups: List<BarChartGroupData>.generate(entries.length, (i) {
            final Color color = categoryColors[entries[i].key] ?? kPrimaryColor;
            return BarChartGroupData(
              x: i,
              barRods: [
                BarChartRodData(
                  toY: entries[i].value,
                  width: 18,
                  color: color,
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(6)),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
