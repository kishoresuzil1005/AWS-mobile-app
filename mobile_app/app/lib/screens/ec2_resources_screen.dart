import 'package:flutter/material.dart';

class EC2ResourcesScreen extends StatelessWidget {
  const EC2ResourcesScreen({super.key});

  Widget resourceTile(String title, String subtitle) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.black12)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.w500)),
          Text(subtitle, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("EC2 Resources"),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          resourceTile("Instances", "3"),
          resourceTile("Key pairs", "3"),
          resourceTile("Load balancers", "0"),
          resourceTile("Network interfaces", "7"),
          resourceTile("Placement groups", "0"),
          resourceTile("Security groups", "10"),
          resourceTile("Volumes", "3"),
        ],
      ),
    );
  }
}
