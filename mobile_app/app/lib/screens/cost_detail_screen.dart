import 'package:flutter/material.dart';

class CostDetailScreen extends StatelessWidget {
  const CostDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text('Cost Management', style: TextStyle(color: Colors.black)),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildSummarySection("407.47", "18%"), // Current Month
            _buildSummarySection("7,857.67", "12%", label: "Forecasted"),
            const Divider(),
            _buildCostChart(), // Use the fl_chart package here
          ],
        ),
      ),
    );
  }

  Widget _buildSummarySection(String amount, String percent, {String label = "Month-to-date"}) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$label costs', style: const TextStyle(fontSize: 14, color: Colors.grey)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('\$$amount USD', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              Row(
                children: [
                  const Icon(Icons.arrow_upward, color: Colors.black, size: 16),
                  Text('$percent', style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              )
            ],
          ),
          const Text('Over last month', style: TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildCostChart() {
    // Placeholder for the chart seen in your reference image
    return Container(
      height: 250,
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300)),
      child: const Center(child: Text("Chart data from /ec2/ec2/cost")),
    );
  }
}
