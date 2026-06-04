import 'package:flutter/material.dart';

enum Weather {
  cloudy(
    title: 'Phnom Penh',
    currentTemp : '12.2°C',
    imagePath: 'assets/ex4/cloudy.png',
    minTemp: 'Min 10.0°C',
    maxTemp: 'Max 30.0°C',
  ),
  sunnyCloudy(
    title: "Paris",
    currentTemp : '22.2°C',
    imagePath: 'assets/ex4/sunnyCloudy.png',
    minTemp: 'Min 10.0°C',
    maxTemp: 'Max 40.0°C',
  ),
  suuny(
    title: 'Rome',
    currentTemp : '45.2°C',
    imagePath: 'assets/ex4/sunny.png',
    minTemp: 'Min 10.0°C',
    maxTemp: 'Max 40.0°C',
  ),
  veryCloudy(
      title: 'Toulouss',
      currentTemp : '45.2°C',
      imagePath: 'assets/ex4/veryCloudy.png',
      minTemp: 'Min 10.0°C',
      maxTemp: 'Max 40.0°C',  
    );

  const Weather({
    required this.imagePath,
    required this.title,
    required this.minTemp,
    required this.maxTemp,
    required this.currentTemp,
  });
  final String title;
  final String imagePath;
  final String currentTemp;
  final String minTemp;
  final String maxTemp;

}

class WeatherCard extends StatelessWidget {
  final Weather weather;
  final Color start;
  final Color end;
  const WeatherCard({super.key, required this.weather , required this.start, required this.end});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(20),
      decoration: BoxDecoration(gradient: LinearGradient(colors: [start, end]), borderRadius: BorderRadius.circular(20)),
      child: Column(
        children: [
          SizedBox(height: 20),
          Row(
            children: [
              SizedBox(width: 10),
              CircleAvatar(
                radius: 30,
                backgroundImage: AssetImage(weather.imagePath),
              ),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(weather.title, style: TextStyle(color: Colors.white, fontSize: 20)),
                  SizedBox(height: 13),
                  Text(
                    weather.minTemp,
                    style: TextStyle(
                      color:  Colors.white70
                    ),
                  ),
                  Text(
                    weather.maxTemp,
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
              Expanded(
                child: Text(weather.currentTemp, textAlign: TextAlign.right, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 40),),
              ),
              SizedBox(width: 20),
            ],
          ),
          SizedBox(height: 40),
        ],
      )
    );
  }
}

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: 40,
                color: Colors.lightBlueAccent,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,

                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 30, 
                          height: 3, 
                          color: Colors.white,
                          margin: EdgeInsets.all(2)),
                        Container(
                          width: 30,
                          height: 3,
                          color: Colors.white,
                          margin: EdgeInsets.all(2),
                        ),
                        Container(
                          width: 30,
                          height: 3,
                          color: Colors.white,
                          margin: EdgeInsets.all(2),
                        ),
                      ],
                    ),
                    SizedBox(width: 15)
                  ],
                )
              ),
              Expanded(
                child: Container(  
                  child: SingleChildScrollView(                
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        WeatherCard(
                          weather: Weather.cloudy,
                          start: Colors.purple.shade200,
                          end: Colors.purple.shade700,
                        ),
                        WeatherCard(weather: Weather.sunnyCloudy, start: Colors.tealAccent, end: Colors.teal),
                        WeatherCard(weather: Weather.veryCloudy, start: Colors.red.shade200, end: Colors.red.shade600),
                        WeatherCard(weather: Weather.suuny, start: Colors.orangeAccent, end: Colors.deepOrangeAccent)
                      ],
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
