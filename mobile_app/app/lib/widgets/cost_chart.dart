import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class CostChart extends StatelessWidget {

  final List chartData;

  const CostChart({super.key, required this.chartData});

  @override
  Widget build(BuildContext context) {

    return BarChart(

      BarChartData(

        gridData: FlGridData(show: true),

        borderData: FlBorderData(show: true),

        titlesData: FlTitlesData(show: true),

        barGroups: chartData.map((day) {

          return BarChartGroupData(

            x: day['index'],

            barRods: [

              BarChartRodData(
                toY: day['cost'],
                color: Colors.purple,
                width: 18,
              ),

            ],
          );

        }).toList(),
      ),
    );
  }
}
