import 'package:flutter/material.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/standalone.dart' as tz;
import 'package:intl/intl.dart';
import 'package:weather/api.dart';

void main() {
  tz.initializeTimeZones();
  runApp(MaterialApp(
    theme: ThemeData(primaryColor: Colors.blueAccent),
    home: const MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final String cityId = 'bishkek';
  final String apiKey = '41aa18abb8974c0ea27098038f6feb1b';
  String? city;
  String? temperature;
  String? weatherDescription;
  String? date1;
  String? iconCode;
  String? Rain;
  String? wind;
  String? humidity;
  @override
  void initState() {
    super.initState();
    fetchWeatherDetails();
  }

  Future<void> fetchWeatherDetails() async {
    try {
      final List<String> details = await fetchWeatherByCityId(cityId, apiKey);
      setState(() {
        city = details[0];
        temperature = convertToCelsius(double.parse(details[1])).toStringAsFixed(1);
        weatherDescription = details[2];
        iconCode = details[5];
        Rain=details[6];
        wind=details[7];
        humidity=details[8];
        int timestamp = int.parse(details[3]);
        DateTime currentTime = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000, isUtc: true);
        int timezoneOffset = int.parse(details[4]);
        String timezoneName = getTimezoneNameFromOffset(timezoneOffset);
        tz.Location location = tz.getLocation(timezoneName);
        tz.TZDateTime localTime = tz.TZDateTime.from(currentTime, location);
        date1 = DateFormat('EEEE, MMMM d').format(localTime);
      });
    } catch (e) {
      setState(() {
        city = 'Error';
        temperature = 'Error';
        weatherDescription = 'Error: $e';
      });
    }
  }

  double convertToCelsius(double kelvin) {
    return kelvin - 273.15;
  }

  String getTimezoneNameFromOffset(int offset) {
    Map<int, String> timezoneOffsets = {
      21600: 'Asia/Bishkek',
    };

    return timezoneOffsets[offset] ?? 'UTC';
  }

  @override
  Widget build(BuildContext context) {
    String? iconUrl1 = iconCode != null
        ? 'http://openweathermap.org/img/wn/$iconCode@2x.png'
        : null;

    return Scaffold(
       backgroundColor: Colors.blueAccent[100],
      appBar: AppBar(
        backgroundColor: Colors.blueAccent[100],
        leading: Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: Image.asset('assets/seathec.png'), // Ваш виджет слева
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: Image.asset('assets/menu.png'), // Ваш виджет справа
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Text(city.toString(), style: const TextStyle(fontSize: 40)),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Text(date1.toString(), style: const TextStyle(fontSize: 10)),
          ),
          Row(
            
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(top: 20, left: 30),
                child: iconUrl1 != null
                    ? Image.network(iconUrl1)
                    : Image.asset('assets/seathec.png'),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 25),
                child: Column(
                  children: <Widget>[
                    Text(temperature ?? 'Loading...',style: const TextStyle(fontSize: 40),),
                    Text(weatherDescription ?? 'Loading...'),
                  ],
                ),
              )
            ],
          ),
          const SizedBox(height: 25,),
          Column(
             mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
             children: [
               Container(
decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(10.0),
    color: Colors.blue[50],
              ),
                width: 300,
                height: 75,
               
              child:  Row(
                children: [
           Image.asset('assets/Rain.png'), // Ваш виджет справа
            const Padding(
            padding:  EdgeInsets.only(right: 10.0),
            child:  Text('RainFall'), 
            
          ),
           Padding(
            padding:  const EdgeInsets.only(left: 120.0),
            child:  Text(Rain.toString()), 
            
          ),
              ],),
              ),]
              ),
              const SizedBox(height: 10,),
          Row(
                mainAxisAlignment: MainAxisAlignment.center,
             children: [
               Container(
                  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(10.0),
    color: Colors.blue[50],
              ),
                width: 300,
                height: 75,
                
                
              child:  Row(
                children: [
           Image.asset('assets/wind.png'), // Ваш виджет справа
            const Padding(
            padding:  EdgeInsets.only(right: 10.0),
            child:  Text('Wind'), 
            
          ),
           Padding(
            padding:  const EdgeInsets.only(left: 120.0),
            child:  Text(wind.toString()), 
            
          ),
              ],),
              ),]
              ),
              const SizedBox(height: 10,),


            
             Row(
                mainAxisAlignment: MainAxisAlignment.center,
             children: [
               Container(
              decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(10.0),
    color: Colors.blue[50],
              ),
                width: 300,
                height: 75,
              child:  Row(
                children: [
           Image.asset('assets/hum.png'), // Ваш виджет справа
            const Padding(
            padding:  EdgeInsets.only(right: 10.0),
            child:  Text('Humidity'), 
            
          ),
           Padding(
            padding:  const EdgeInsets.only(left: 120.0),
            child:  Text(humidity.toString()), 
            
          ),
              ],),
              ),]
              ),
            ],
          )
        ],
      ),
    );
  }
}


