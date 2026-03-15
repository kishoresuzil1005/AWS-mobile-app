import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:fl_chart/fl_chart.dart';

class CostExplorerScreen extends StatefulWidget {
  const CostExplorerScreen({super.key});

  @override
  State<CostExplorerScreen> createState() => _CostExplorerScreenState();
}

class _CostExplorerScreenState extends State<CostExplorerScreen> {

  List dailyCost = [];
  bool loading = true;
  double totalCost = 0;

  @override
  void initState() {
    super.initState();
    fetchCost();
  }

  Future<void> fetchCost() async {

    final response =
        await http.get(Uri.parse("http://localhost:8000/cost/daily"));

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      setState(() {
        dailyCost = data["daily_cost"];
        totalCost = dailyCost.fold(
            0, (sum, item) => sum + item["cost"]);
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    if (loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(

      appBar: AppBar(
        backgroundColor: const Color(0xFF232F3E),
        title: const Text("Cost Explorer"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            /// Total Cost
            Center(
              child: Text(
                "\$${totalCost.toStringAsFixed(2)}",
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// Chart
            SizedBox(
              height: 200,
              child: BarChart(
                BarChartData(

                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                  ),

                  borderData: FlBorderData(show: false),

                  titlesData: FlTitlesData(

                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        interval: 50,
                      ),
                    ),

                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {

                          int index = value.toInt();

                          if (index >= dailyCost.length) {
                            return const Text("");
                          }

                          String date = dailyCost[index]["date"];

                          return Text(
                            date.substring(5),
                            style: const TextStyle(fontSize: 10),
                          );
                        },
                      ),
                    ),

                    rightTitles:
                        const AxisTitles(sideTitles: SideTitles(showTitles: false)),

                    topTitles:
                        const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),

                  barGroups: List.generate(
                    dailyCost.length,
                    (index) {

                      final cost = dailyCost[index]["cost"];

                      return BarChartGroupData(
                        x: index,
                        barRods: [

                          BarChartRodData(
                            toY: cost.toDouble(),
                            width: 12,
                            borderRadius: BorderRadius.circular(4),
                            color: const Color(0xFFFF9900), // AWS orange
                          )

                        ],
                      );
                    },
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// Daily Cost List
            Expanded(
              child: ListView.builder(
                itemCount: dailyCost.length,
                itemBuilder: (context, index) {

                  final item = dailyCost[index];

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),

                    child: Row(

                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,

                      children: [

                        Text(
                          item["date"],
                          style: const TextStyle(fontSize: 14),
                        ),

                        Text(
                          "\$${item["cost"].toStringAsFixed(2)}",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
