import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class LineChartWidget extends StatelessWidget {
  final List<double> values;
  const LineChartWidget({super.key, required this.values});

  @override
  Widget build(BuildContext context) {
    final spots = values.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value)).toList();
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: LineChart(LineChartData(
        borderData: FlBorderData(show: true),
        gridData: FlGridData(show: true),
        titlesData: FlTitlesData(show: true),
        lineBarsData: [LineChartBarData(spots: spots, isCurved: true, dotData: FlDotData(show: false), barWidth: 3)],
      )),
    );
  }
}

class PieChartWidget extends StatelessWidget {
  final Map<String, double> dataMap;
  const PieChartWidget({super.key, required this.dataMap});

  @override
  Widget build(BuildContext context) {
    final sections = dataMap.entries.map((e) => PieChartSectionData(value: e.value, title: e.key, radius: 50)).toList();
    if (sections.isEmpty) return const Center(child: Text('No data'));
    return PieChart(PieChartData(sections: sections, sectionsSpace: 2));
  }
}
