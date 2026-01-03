import 'dart:convert';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:weather_app/additional_info.dart';
import 'package:weather_app/hidden.dart';
import 'package:weather_app/weather_forecast_card.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {

  TextEditingController textEditingController=TextEditingController();
  @override
  void initState() {
    super.initState();
    getCurrentWeather();
  }
  @override
  void dispose() {
    textEditingController.dispose();
    super.dispose();
  }

  Future<Map<String, dynamic>> getCurrentWeather() async {
    try {
      final city = textEditingController.text.isEmpty ? 'London' : textEditingController.text;

      final result = await http.get(
        Uri.parse(
          'https://api.openweathermap.org/data/2.5/forecast?q=$city&APPID=$openWeatherAPIKey',
        ),
      );
      final data = jsonDecode(result.body);
      if (data['cod'] != '200') {
        throw 'an unexpected error occured';
      }
      ;
      return data;
      // temp=data["list"][0]["main"]["temp"];
    } catch (e) {
      throw e.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Weather App",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(onPressed: () {
            setState(() {

            });
          }, icon: const Icon(Icons.refresh)),
        ],
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: getCurrentWeather(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: const CircularProgressIndicator.adaptive());
          }
          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }
          final data = snapshot.data!;
          final currentTemp = data["list"][0]["main"]["temp"];
          final currentSky = data['list'][0]["weather"][0]['main'];
          final currPressure= data["list"][0]["main"]["pressure"];
          final currHumidity= data["list"][0]["main"]["humidity"];
          final currWindSpeed= data["list"][0]["wind"]["speed"];
          return Padding(
            padding: EdgeInsets.all(18),
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // search bar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 10),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: textEditingController,
                            decoration: InputDecoration(
                              hintText: 'Enter city name',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              filled: true,
                              fillColor: Colors.black,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              // Triggers rebuild with new city
                            });
                          },
                          child: const Text('Search'),
                        ),
                      ],
                    ),
                  ),

                  //   main card
                  SizedBox(
                    width: double.infinity,
                    child: Card(
                      elevation: 10,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                          child: Padding(
                            padding: EdgeInsets.all(15),

                            child: Column(
                              children: [
                                Text(
                                  '$currentTemp k',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24,
                                  ),
                                ),
                                SizedBox(height: 15),
                                Icon(
                                  currentSky == 'Clouds' || currentSky == "Rain"
                                      ? Icons.cloud
                                      : Icons.sunny,
                                  size: 60,
                                ),
                                SizedBox(height: 15),
                                Text(currentSky, style: TextStyle(fontSize: 20)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  //   weather forecast cards
                  Text(
                    'Weather Forecast',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                  ),
                  SizedBox(height: 16),
                  // SingleChildScrollView(
                  //   scrollDirection: Axis.horizontal,
                  //   child: Row(
                  //     children: [
                  //       for(int i=1;i<6;i++)
                  //       HourlyWeatherForecast(
                  //         time: data['list'][i]['dt'].toString(),
                  //         temperature: data['list'][i]['main']['temp'].toString(),
                  //         weathericon: data['list'][i]['weather'][0]['main']=='Rain'||
                  //             data['list'][i]['weather'][0]['main']=='Clouds'?Icons.cloud:Icons.sunny,
                  //       ),
                  //
                  //     ],
                  //   ),
                  // ),
                  SizedBox(
                    height: 150,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                       itemBuilder: (context,index){
                        final hourlyForecast=data['list'][index+1];
                        final time=DateTime.parse(hourlyForecast['dt_txt']);
                        return HourlyWeatherForecast(
                            time: DateFormat.Hm().format(time),
                            weathericon: hourlyForecast['weather'][0]['main']=='Rain'||
                                      hourlyForecast['weather'][0]['main']=='Clouds'?Icons.cloud:Icons.sunny,
                            temperature: hourlyForecast['main']['temp'].toString());
                       },
                    ),
                  ),

                  const SizedBox(height: 20),
                  // additional info
                  Text(
                    'Additional Info',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      AdditionalInfo(
                        icons: Icons.water_drop,
                        weather: 'humidity',
                        value: '$currHumidity',
                      ),
                      AdditionalInfo(
                        icons: Icons.wind_power,
                        weather: 'wind speed',
                        value: '$currWindSpeed',
                      ),
                      AdditionalInfo(
                        icons: Icons.compress,
                        weather: 'pressure',
                        value: '$currPressure',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
