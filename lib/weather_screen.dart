// ignore_for_file: depend_on_referenced_packages

// import 'dart:nativewrappers/_internal/vm/lib/ffi_native_type_patch.dart';
import 'dart:convert';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:weather_app/additional_info.dart';

import 'hourly_changes.dart';
// import 'humidity.dart';
// import 'pressure.dart';
// import 'wind_speed.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  late Future<Map<String, dynamic>> weather;
  String cityName = "Karachi";
  //  double temperature=0;

  // @override
  // void initState() {
  //   super.initState();
  //   getWeather();
  // }
  
  Future<Map<String, dynamic>> getWeather() async {
    try {
      
    final res = await http.get(Uri.parse(
      "https://api.openweathermap.org/data/2.5/forecast?q=$cityName&APPID=715ba15db341a84fc20b5479ee20d782"
      ),
      );
      
      final data =jsonDecode(res.body);
      if(data['cod']!= '200'){
        throw "An error occured";
      }
        return data;
      // setState(() {
      //   temperature = 
        // data['list'][0]['main']['temp']-273.15;
        //  }
        // );
      // print(data['list'][0]['main']['temp']);
    } catch (e) {
      throw e.toString();
      
    } 
   
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    weather=getWeather();
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: const Text("Weather App",
        style: TextStyle(
          fontWeight: FontWeight.bold,
        ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: (){
              showDialog(context: context, builder: (BuildContext context){
                return AlertDialog(
                  title: const Text("Search City"),
                  content: TextField(
                    onChanged: (value){
                       cityName = value;
                    },
                    decoration: const InputDecoration(
                      hintText: "Enter City Name",
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.text,
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Cancel")),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          weather = getWeather();
                        });
                        Navigator.pop(context);
                      },
                       child: const Text("Search")),
                  ],
                );
              }
              );
            },
            icon: const Icon(Icons.search),
            
            )
        ],
      ),
      // temperature==0 ? const CircularProgressIndicator() : 
      body:  FutureBuilder(
        future: weather,
        builder: (context,snapshot) {
          print(snapshot);
          if(snapshot.connectionState == ConnectionState.waiting){
            return Center(child: const CircularProgressIndicator.adaptive());

          }

          if(snapshot.hasError){
            return Center(child: Text(snapshot.error.toString()));
          }
          final data =  snapshot.data!;
          final temperature = data['list'][0]['main']['temp'];
          final description = data['list'][0]['weather'][0]['description'];
          final String iconCode = data['list'][0]['weather'][0]['icon'];
          final pressure = data['list'][0]['main']['pressure'];
          final humidity = data['list'][0]['main']['humidity'];
          final windspeed = data['list'][0]['wind']['speed'];
            
          return Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              // main card
              SizedBox(
                width: double.infinity,
                child: Card(
                  elevation: 10,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: BackdropFilter(filter: ImageFilter.blur(
                      sigmaX: 10,
                      sigmaY: 10, ),
                      
                    // ${double.parse(temperature as String)-273.15}
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        children: [
                          //
                          Text("${(temperature-273.15).round()}°C",
                          style: TextStyle(
                            fontSize: 35,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 15,),
                         Image.network(
  "https://openweathermap.org/img/wn/$iconCode@2x.png",
  width: 100,
  height: 80,
),

                          const SizedBox(height: 15,),
                          Text(description,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500
                          ),
                          ),
                        ],
                      ),
                    ),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              const Text("Weather Forecast",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold
              ),
              ),
              const SizedBox(
                height: 10,
              ),
              // SingleChildScrollView(
              //   scrollDirection: Axis.horizontal,
              //   child: Row(
              //     children: [
              //       for (int i=0; i<5; i++)
              //         HourlyChanges(time: data['list'][i+1]['dt'].toString(),
              //         // icon: Image.network(
              //         //     "https://openweathermap.org/img/wn/$iconCode@2x.png",
              //         //         width: 100,
              //         //         height: 80,
              //         // ),
              //         temperature: data['list'][i+1]['main']['temp'],)
              //       ,
              //       // HourlyChanges(time: "05:00",temperature: "26°C",),
              //       // HourlyChanges(time: "07:00",temperature: "24°C",),
              //       // HourlyChanges(time: "09:00",temperature: "23°C",),
              //       // HourlyChanges(time: "11:00",temperature: "23°C",),
              //            ],
              //   ),
              // ),
              // weather forecast
              SizedBox(
                height: 150,
                
                child: ListView.builder(
                  itemCount: 5,
                  scrollDirection : Axis.horizontal,
                  itemBuilder: (context, index) {
                    final hourlyforecast = data['list'][index+1];
                    final time = DateTime.parse(hourlyforecast['dt_txt']);
                    return HourlyChanges(
                      time: DateFormat.j().format(time) ,
                      iconcode: hourlyforecast['weather'][0]['icon'],
                      temperature: hourlyforecast['main']['temp'],);
                  },
                ),
              ),
             const SizedBox(
                height: 20,
              ),
              const Text("Additional Information",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold
              ),
              ),
              const SizedBox(
                height: 15,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  AdditionalInfo(icon: Icons.water_drop_rounded, label:  "Humidity", value: "$humidity%",),
                  AdditionalInfo(icon: Icons.air, label:  "Wind Speed", value: "${windspeed}m/s",),
                  AdditionalInfo(icon: Icons.swap_horiz, label:  "Pressure", value: "${pressure}mbar",),
                  
                  
                ],
              )
            ]
          ),
        );
        },
      ),
    );
  }
}

