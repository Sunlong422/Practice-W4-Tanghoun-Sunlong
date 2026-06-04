import 'package:flutter/material.dart';

class HobbyCard extends StatelessWidget {
  final IconData icon;
  final String hobby;
  final Color color;

  const HobbyCard({
    super.key,
    required this.icon,
    required this.hobby,
    this.color = Colors.green,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(30),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: color),
      // decoration: Deco,
      child: Row(
        children: [
          SizedBox(width: 30),
          Icon(icon, color: Colors.white),
          SizedBox(width: 20),
          Text(hobby, style: TextStyle(color: Colors.white, fontSize: 40)),
        ],
      ),
    );
  }
}

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            children: [
              SizedBox(
                child: Text(
                  "My Hobbies",
                  style: TextStyle(color: Colors.black, fontSize: 40),
                ),
              ),
              Expanded(child: Container(
                  color: Colors.grey,
                  child: Container(
                    margin: EdgeInsets.all(40),
                    color: Colors.grey,
                    child: SingleChildScrollView( 
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          HobbyCard(icon: Icons.gamepad, hobby: "Play games"),
                          SizedBox(height: 10),
                          HobbyCard(
                            icon: Icons.sports_basketball,
                            hobby: "Basketball",
                          ),
                          SizedBox(height: 10),
                          HobbyCard(icon: Icons.run_circle, hobby: "Run", color: Colors.blueAccent,),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
                           
            ],
          ),
        ),
      ),
    ),
  );
}
