import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
class CityDropdown extends StatefulWidget {
  final Function(String) city;
   CityDropdown({super.key,required this.city});

  @override
  State<CityDropdown> createState() => _CityDropdownState();
}


class _CityDropdownState extends State<CityDropdown> {

  List menuItems = [];


api1Call(search) async {
  setState(() {
    loading=true;
  });
 var url =
      Uri.parse('https://geocoding-api.open-meteo.com/v1/search?name=$search&language=en&format=json');
  var response = await http.get(url);

  if (response.statusCode == 200) {
    // If the server did return a 200 OK response,
    // then parse the JSON.
    menuItems.clear();
    var data = response.body;
    //print(data);
    var decodedData =  jsonDecode(data);
    var results = decodedData['results'];
    for (var i = 0; i < results.length; i++) {
      var name = results[i]['name'];
      var country = results[i]['country'];
      var latitude = results[i]['latitude'];
      var longitude = results[i]['longitude'];
      setState(() {
        menuItems.add("$name,$country--($latitude,$longitude)");
        loading=false;
      });
      
    }
    print("menuItems: $menuItems");
print("loading: $loading");
  } else {
    // If the server did not return a 200 OK response,
    // then throw an exception.
    throw Exception('Failed to load album');
  }
}

bool loading=true;
  @override
  Widget build(BuildContext context) {

    return 
   Autocomplete(optionsBuilder: (TextEditingValue textEditingValue) {
    
    print(textEditingValue.text);
      api1Call(textEditingValue.text);
      if (textEditingValue.text == '') {
        return  Iterable<String>.empty();
      }
      return
   menuItems
          .map((item) => "$item")
          .where((item) => item
              .toLowerCase()
              .contains(textEditingValue.text));
    }, onSelected: (selection) {
      print('$selection');
      widget.city(selection);
    },
    
    );
  }
}