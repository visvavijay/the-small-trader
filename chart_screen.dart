import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class ChartScreen extends StatelessWidget {
  const ChartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final spots = [
      FlSpot(0, 100),
      FlSpot(1, 105),
      FlSpot(2, 102),
      FlSpot(3, 110),
      FlSpot(4, 108),
      FlSpot(5, 115),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Sample Price Chart')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: LineChart(
          LineChartData(
            lineBarsData: [
              LineChartBarData(
                spots: spots,
                isCurved: true,
                dotData: FlDotData(show: false),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
