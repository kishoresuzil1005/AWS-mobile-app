import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'cost_explorer_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  Map<String,dynamic>? services;
  List history = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  loadData() async {

    services = await ApiService.getServiceSummary();
    history = await ApiService.getServiceHistory();

    setState(() {});
  }

  Widget awsCard({required Widget child}) {

    return Container(
      margin: EdgeInsets.only(bottom:16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Color(0xffF5F7F9),

      appBar: AppBar(
        title: Text("AWS FinOps"),
        backgroundColor: Color(0xff232F3E),
      ),

      body: Padding(
        padding: EdgeInsets.all(16),

        child: ListView(

          children: [

            /// COST EXPLORER CARD
            awsCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text("Cost Explorer",
                      style: TextStyle(
                          fontSize:18,
                          fontWeight: FontWeight.bold)),

                  SizedBox(height:6),

                  Text("Analyze your AWS costs"),

                  SizedBox(height:12),

                  Align(
                    alignment: Alignment.bottomRight,
                    child: TextButton(
                      child: Text("VIEW"),
                      onPressed: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:(context)=>CostExplorerScreen(),
                          ),
                        );
                      },
                    ),
                  )
                ],
              ),
            ),

            /// FREE TIER
            awsCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text("Free Tier Usage",
                      style: TextStyle(
                          fontSize:18,
                          fontWeight: FontWeight.bold)),

                  SizedBox(height:6),

                  Text("Monitor AWS free tier usage"),

                  SizedBox(height:12),

                  Align(
                    alignment: Alignment.bottomRight,
                    child: TextButton(
                      child: Text("VIEW"),
                      onPressed: (){},
                    ),
                  )
                ],
              ),
            ),

            /// TOTAL SERVICES
            awsCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text("Running Services",
                      style: TextStyle(
                          fontSize:18,
                          fontWeight: FontWeight.bold)),

                  SizedBox(height:10),

                  services == null
                      ? CircularProgressIndicator()
                      : Wrap(
                    spacing:20,
                    children: [

                      serviceTile("EC2",services!["ec2"]),
                      serviceTile("ECS",services!["ecs"]),
                      serviceTile("RDS",services!["rds"]),
                      serviceTile("S3",services!["s3"]),

                    ],
                  )
                ],
              ),
            ),

            /// RECENT SERVICES
            awsCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text("Recent Activity",
                      style: TextStyle(
                          fontSize:18,
                          fontWeight: FontWeight.bold)),

                  SizedBox(height:10),

                  ...history.take(5).map((e){

                    return ListTile(
                      title: Text(e["event"]),
                      subtitle: Text(e["service"]),
                    );

                  }).toList()
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }

  Widget serviceTile(String name, dynamic count){

    return Column(
      children: [

        Text(name,
            style: TextStyle(
                fontWeight: FontWeight.bold)),

        Text(count.toString())

      ],
    );
  }
}
