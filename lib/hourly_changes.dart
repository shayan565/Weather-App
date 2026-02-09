import 'package:flutter/material.dart';

class HourlyChanges extends StatelessWidget {
  final String time;
  // final IconData icon;
  final temperature;
  final String iconcode;
   const HourlyChanges
  ({super.key,
   required this.time,
   required this.iconcode,
  //  required this.icon,
   required this.temperature});

  @override
  Widget build(BuildContext context) {
    return Card(
              elevation: 10,
              child: Container(
                width: 100,
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20)
                ),
                child: Column(
                  children: [
                    Text(time,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,),
                    SizedBox(height: 10,),
                    Image.network(
                      "https://openweathermap.org/img/wn/$iconcode@2x.png",
                      width: 40,
                      height: 40,
                    ),
                    SizedBox(height: 10,),
                    Text("${(temperature-273.15).round()}°C",
                    style: TextStyle(
                      fontSize: 18
                    ),
                    maxLines: 1,),
                    SizedBox(height: 10,),
                  ],
                ),
              ),

            );
  }
}
