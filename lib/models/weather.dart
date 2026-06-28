class Weather {
  final double latitude;
  final double longitude;
  final double temperature;
  final String condition;
  final String temperatureStatus;
  final String humidityStatus;

  Weather({
    required this.latitude,
    required this.longitude,
    required this.temperature,
    required this.condition,
    required this.temperatureStatus,
    required this.humidityStatus,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    final data = json['data'];

    return Weather(
      latitude: (data['location']['latitude'] as num).toDouble(),
      longitude: (data['location']['longitude'] as num).toDouble(),
      temperature: (data['weather']['temperature'] as num).toDouble(),
      condition: data['weather']['condition'],
      temperatureStatus: data['weather']['temperatureStatus'],
      humidityStatus: data['weather']['humidityStatus'],
    );
  }
}