import 'package:flutter/material.dart';

class Pressure extends StatelessWidget {
  const Pressure({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(Icons.swap_horiz,
        size: 40,),
        SizedBox(height: 10,),
        Text("Pressure",
        style: TextStyle(
          fontSize: 18
        ),),
        SizedBox(height: 10,),
        Text("1002 hPa",
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold
        ),)
      ],
    );
  }
}