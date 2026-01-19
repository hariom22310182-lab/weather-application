import 'dart:convert';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/additional_info.dart';
import 'package:weather_app/hourly_forcast.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/secrets.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  String city = 'Pune';
  Future<Map<String, dynamic>> getcurrentWeather() async {
    try {
      

      final result = await http.get(
        Uri.parse(
          'https://api.openweathermap.org/data/2.5/forecast?q=$city&APPID=$apikey',
        ),
      );
      final data = jsonDecode(result.body);
      if (data['cod'] != '200') {
        throw 'An unexpected error occured';
      }
      return data;
      //
    } catch (e) {
      throw e.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Weather $city'),
        centerTitle: true,
        actions: [IconButton(onPressed: () {
          setState(() {});
        }, icon: Icon(Icons.refresh))],
      ),
      body: FutureBuilder(
        future: getcurrentWeather(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator.adaptive());
          }
          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }
          final data = snapshot.data!;
          final currtemp = data['list'][0]['main']['temp'];
          final currsky = data['list'][0]['weather'][0]['main'];
          final currpressure = data['list'][0]['main']['pressure'];
          final currhumidity = data['list'][0]['main']['humidity'];
          final currwindspeed = data['list'][0]['wind']['speed'];
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: double.infinity,

                  child: Card(
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),

                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              Text(
                                '$currtemp K',
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 16),
                              Icon(
                                currsky == 'Clouds'
                                    ? Icons.cloud
                                    : currsky == 'Rain'
                                    ? Icons.thunderstorm
                                    : Icons.sunny,
                                size: 65,
                              ),
                              SizedBox(height: 16),
                              Text(currsky, style: TextStyle(fontSize: 20)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  'Weather Forcast',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),

              // The below code would bring more load to the app and the app may not work properly. 
              //But everything is correct and is same as Listview.builder()

                // SingleChildScrollView(
                //   scrollDirection: Axis.horizontal,
                //   child: Row(
                //     children: [
                //       for (int i = 1; i <= 39; i++)
                //         Hourlyforcast(
                //           time: data['list'][i]['dt'].toString(),
                //           icon:
                //               data['list'][i]['weather'][0]['main'] == 'Clouds'
                //               ? Icons.cloud
                //               : data['list'][i]['weather'][0]['main'] == 'Rain'
                //               ? Icons.thunderstorm
                //               : Icons.sunny,
                //           temp: data['list'][i]['main']['temp'].toString(),
                //         ),
                //     ],
                //   ),
                // ),

                SizedBox(
                  height: 140,
                  child: ListView.builder(
                    itemCount: 5,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      final time = DateTime.parse(data['list'][index + 1]['dt_txt']);
                      return Hourlyforcast(
                        time: DateFormat.j().format(time) ,
                        icon:
                            data['list'][index + 1]['weather'][0]['main'] ==
                                'Clouds'
                            ? Icons.cloud
                            : data['list'][index + 1]['weather'][0]['main'] ==
                                  'Rain'
                            ? Icons.thunderstorm
                            : Icons.sunny,
                        temp: data['list'][index + 1]['main']['temp'].toString(),
                      );
                    },
                  ),
                ),

                SizedBox(height: 20),

                Text(
                  'Additional Information',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 5),
                Row(
                  children: [
                    AdditionalInfo(
                      icon: Icons.water_drop,
                      label: 'Humidity',
                      value: currhumidity.toString(),
                    ),
                    AdditionalInfo(
                      icon: Icons.air,
                      label: 'Wind Speed',
                      value: currwindspeed.toString(),
                    ),
                    AdditionalInfo(
                      icon: Icons.thermostat,
                      label: 'Pressure',
                      value: currpressure.toString(),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
