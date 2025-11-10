import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class WeatherWidget extends StatefulWidget {
  String lat,long,place;
   WeatherWidget({super.key, this.lat="", this.long="",this.place="" });

  @override
  State<WeatherWidget> createState() => _WeatherWidgetState();
}

class _WeatherWidgetState extends State<WeatherWidget> {

@override
  void initState() {
    // TODO: implement initState
    super.initState();
print(" widget.lat: ${widget.lat}, widget.long: ${widget.long} ");
apicall();


  }

var temp,windspeed;


apicall() async {

var url =
      Uri.parse("https://api.open-meteo.com/v1/forecast?latitude=${widget.lat}&longitude=${widget.long}&current_weather=true");
  var response = await http.get(url);

  if (response.statusCode == 200) {
   setState(() {
      var data = response.body;
    print("weather data: $data");

    var current_weather=jsonDecode(data);

current_weather=current_weather['current_weather'];


print("current_weather is $current_weather");

setState(() {
  temp=current_weather['temperature'].toString();
  windspeed=current_weather['windspeed'].toString();
});

   });
   
  } else {
    // If the server did not return a 200 OK response,
    // then throw an exception.
    throw Exception('Failed to load album');
  }
}

  @override
  Widget build(BuildContext context) {
    return  Column(
      children: [
        Text("Weather for ${widget.place}"),
        Text("Temperature: ${temp==null?"Loading...":temp+" °C"}"),
        Text("Windspeed: ${windspeed==null?"Loading...":windspeed+" km/h"}"),

      ],
    );
  }
}