import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:fl_chart/fl_chart.dart';

void main() {
  runApp(const AwsDashboardApp());
}

class AwsDashboardApp extends StatelessWidget {
  const AwsDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AWS Mobile Console',
      theme: ThemeData(fontFamily: 'Roboto'),
      home: const AwsHomePage(),
    );
  }
}

class AwsHomePage extends StatelessWidget {
  const AwsHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F3F3),
      appBar: AppBar(
        backgroundColor: const Color(0xFF232F3E),
        title: const Text("AWS", style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      drawer: const Drawer(
        child: Center(child: Text("Navigation Drawer")),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          CostSummaryCard(),
          SizedBox(height: 12),
          DashboardCard(
            title: "Free Tier Usage",
            description: "Monitor your free tier resources",
          ),
          SizedBox(height: 12),
          DashboardCard(
            title: "Billing and Cost Management",
            description: "View billing dashboard and details",
          ),
        ],
      ),
    );
  }
}

class CostSummaryCard extends StatelessWidget {
  const CostSummaryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text(
              "Cost Summary",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CostExplorerScreen(),
                  ),
                );
              },
              child: const Text(
                "VIEW",
                style: TextStyle(
                    color: Color(0xFF5E35B1), fontWeight: FontWeight.bold),
              ),
            )
          ]),
          const SizedBox(height: 4),
          const Text(
            "Month-to-date costs",
            style: TextStyle(fontSize: 14, color: Color(0xFF6B7280)),
          ),
          const SizedBox(height: 12),
          const Text(
            "\$464.06",
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Row(children: const [
            Icon(Icons.trending_up, color: Color(0xFF2ECC71), size: 18),
            SizedBox(width: 6),
            Text(
              "Over last month ↑93%",
              style:
                  TextStyle(color: Color(0xFF2ECC71), fontWeight: FontWeight.w500),
            ),
          ])
        ]),
      ),
    );
  }
}

class DashboardCard extends StatelessWidget {
  final String title;
  final String description;

  const DashboardCard({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Expanded(
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Text(description,
                  style: const TextStyle(
                      fontSize: 14, color: Color(0xFF6B7280))),
            ]),
          ),
          TextButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const CostExplorerScreen(),
                ),
              );
            },
            child: const Text(
              "VIEW",
              style: TextStyle(
                  color: Color(0xFF5E35B1), fontWeight: FontWeight.bold),
            ),
          ),
        ]),
      ),
    );
  }
}

class CostExplorerScreen extends StatefulWidget {
  const CostExplorerScreen({super.key});

  @override
  State<CostExplorerScreen> createState() => _CostExplorerScreenState();
}

class _CostExplorerScreenState extends State<CostExplorerScreen> {
  List dailyCost = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchDailyCost();
  }

  Future<void> fetchDailyCost() async {
    final response =
        await http.get(Uri.parse("http://localhost:8000/cost/daily"));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        dailyCost = data["daily_cost"];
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

    double totalCost = 0;
    for (var item in dailyCost) {
      totalCost += item["cost"];
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Cost Explorer")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          Text(
            "\$${totalCost.toStringAsFixed(2)}",
            style: const TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 250,
            child: BarChart(
              BarChartData(
                barGroups: List.generate(dailyCost.length, (index) {
                  final cost = dailyCost[index]["cost"];

                  return BarChartGroupData(
                    x: index,
                    barRods: [
                      BarChartRodData(
                        toY: cost.toDouble(),
                        width: 18,
                        color: Colors.purple,
                      )
                    ],
                  );
                }),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (value, meta) {
                        int index = value.toInt();
                        if (index >= dailyCost.length) return const Text("");

                        String date = dailyCost[index]["date"];
                        return Text(date.substring(5),
                            style: const TextStyle(fontSize: 10));
                      },
                    ),
                  ),
                ),
                gridData: FlGridData(show: true),
                borderData: FlBorderData(show: false),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: dailyCost.length,
              itemBuilder: (context, index) {
                final item = dailyCost[index];

                return ListTile(
                  title: Text(item["date"]),
                  trailing: Text(
                    "\$${item["cost"].toStringAsFixed(2)}",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                );
              },
            ),
          )
        ]),
      ),
    );
  }
}
