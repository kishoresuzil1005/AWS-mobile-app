import 'package:flutter/material.dart';

class ServiceCostTile extends StatelessWidget {

  final String name;
  final double cost;
  final Color color;

  const ServiceCostTile({
    super.key,
    required this.name,
    required this.cost,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {

    return ListTile(

      leading: Container(
        width: 20,
        height: 20,
        color: color,
      ),

      title: Text(name),

      trailing: Text("\$${cost.toStringAsFixed(2)}"),
    );
  }
}
