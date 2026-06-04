import 'package:flutter/material.dart';

enum types{
  primary(Colors.blue), secondary(Colors.green), disabled(Colors.grey);
  final Color color;
  const types(this.color);
}
enum positions{iconLeft, iconRight}


class CustomButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final positions position;
  final types type;

  const CustomButton({super.key, required this.label, required this.icon, this.position=positions.iconLeft, this.type=types.primary});

  @override
  Widget build(BuildContext context){
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),
        color: type.color,
      ),
      margin: EdgeInsets.all(20),
      child: Center(
        child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: position == positions.iconLeft
            ? [Icon(icon,color: Colors.black54,), const SizedBox(width: 8), Text(label, style: TextStyle(color: Colors.black54, fontSize: 30))]
            : [Text(label, style: TextStyle(color: Colors.black54, fontSize: 30)), const SizedBox(width: 8), Icon(icon,color: Colors.black54,)],
        ),
      )
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: Scaffold(
      body: Center(
          child: Column(
            children: [
              Text("Custom buttoms", style: TextStyle(color: Colors.black, fontSize: 50),
              ),
              SizedBox(height: 10,),
              CustomButton(label: "Submit", icon: Icons.check),
              CustomButton(label: "Time", icon: Icons.watch_later, position: positions.iconRight, type: types.secondary,)
            ],
          )
        )
      )
    )
  );
}
