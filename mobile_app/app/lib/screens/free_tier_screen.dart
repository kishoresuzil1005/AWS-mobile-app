import 'package:flutter/material.dart';

class FreeTierScreen extends StatelessWidget {
  const FreeTierScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Free Tier Usage"),
      ),

      body: ListView(

        children: const [

          ListTile(
            title: Text("EC2 Free Tier"),
            trailing: Text("60%"),
          ),

          ListTile(
            title: Text("S3 Free Tier"),
            trailing: Text("40%"),
          ),

          ListTile(
            title: Text("Lambda Free Tier"),
            trailing: Text("20%"),
          ),

        ],
      ),
    );
  }
}
