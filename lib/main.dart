import 'package:flutter/material.dart';
import 'package:wthr_app/city_dropdown.dart';
import 'package:wthr_app/weather.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wthr Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Weather Demo'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {


 city(String cityName){
setState(() {
  lat="";long="";place="";
});

  print("City selected: $cityName");
  setState(() {
    lat=cityName.toString().split("--")[1].split(",")[0].replaceAll("(", "") ;
    long=cityName.toString().split("--")[1].split(",")[1].replaceAll(")", "");
    place="${cityName.toString().split("--")[0]}";


    print(" Lat: $lat, Long: $long, Place: $place");
  });
  }


String lat="",long="",place="";
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body:  Column(
        children: [
          Text(
            'Weather App Home Page',
          ),

          CityDropdown(city:city),
Spacer(),
         place==""?Container(): WeatherWidget(lat:lat,long:long,place:place,key: Key(place),),
         Spacer()
        ],
      ),
    );
  }
}
