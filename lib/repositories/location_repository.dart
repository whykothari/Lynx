// import 'dart:convert';
// import 'package:http/http.dart' as http;

// import '../models/models.dart';

// class LocationRepository {
//   // TODO update Google maps API key
//   final String key = 'API_KEY';
//   final String types = 'geocode';

//   Future<Location> getLocation(String location) async {
//     // TODO update url
//     final String url =
//         'https://maps.googleapis.com/maps/api/place/findplacefromtext/json?input=$Location&inputtype=textquery&fields=formatted_address,name,geometry&key=$key';
//     var response = await http.get(Uri.parse(url));
//     var json = jsonDecode(response.body);
//     var result = json['candidates'][0] as Map<String, dynamic>;
//     return Location.fromJson(result);
//   }
// }
