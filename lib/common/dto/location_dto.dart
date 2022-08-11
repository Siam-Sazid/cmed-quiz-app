class Location {
  double? latitude;
  double? longitude;
  double? altitude;

  Location({this.latitude, this.longitude, this.altitude});

  Location.fromJson(Map<String, dynamic> json) {
    latitude = json['latitude'];
    longitude = json['longitude'];
    altitude = json['altitude'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    data['altitude'] = altitude;
    return data;
  }
}