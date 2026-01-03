import 'package:flutter/material.dart';

class HourlyWeatherForecast extends StatelessWidget {
  final String time;
  final IconData weathericon;
  final String temperature;
  const HourlyWeatherForecast ({super.key,
  required this.time,
    required this.weathericon,
    required this.temperature,



  });

  @override
  Widget build(BuildContext context) {
    return  Card(
    elevation: 8,
    child: Container(
    width: 100,
    padding: EdgeInsets.all(6),
    decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(10),
    ),
    child: Column(
    children: [
    Text(
    time,
    style: TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 20,
    ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    ),
    SizedBox(height: 10),
    Icon(weathericon, size: 50),
    SizedBox(height: 10),
    Text(temperature, style: TextStyle(fontSize: 18)),
],
),
),
);
  }
}
