import 'package:equatable/equatable.dart';

class Location extends Equatable {
  final String locationId;
  final String name;
  final num latitude;
  final num longitude;

  const Location({
    this.locationId = '',
    this.name = '',
    required this.latitude,
    required this.longitude,
  });

  static const initialLocation = Location(latitude: 0, longitude: 0);

  Location copyWith({
    String? locationId,
    String? name,
    num? latitude,
    num? longitude,
  }) {
    return Location(
      locationId: locationId ?? this.locationId,
      name: name ?? this.name,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }

  factory Location.fromJson(Map<String, dynamic> json) {
    if (json.keys.contains('location_id')) {
      return Location(
        locationId: json['location_id'],
        name: json['name'],
        latitude: json['geometry']['location']['latitude'],
        longitude: json['geometry']['longitude']['longitude'],
      );
    } else {
      return Location(
        locationId: json['location_id'],
        name: json['name'],
        latitude: json['latitude'],
        longitude: json['longitude'],
      );
    }
  }

  Map<String, dynamic> toMap() {
    return {
      'location_id': locationId,
      'name': name,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  @override
  List<Object?> get props => [locationId, name, latitude, longitude];
}
