class Destination {
  final String destinationId;
  final String name;
  final String description;
  final String provinceId;
  final String provinceName;
  final double? latitude;
  final double? longitude;
  final String? thumbnailUrl;
  final double? temperature;
  final String? weatherCondition;
  final DateTime? startDate;
  final DateTime? endDate;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String userId;

  Destination({
    required this.destinationId,
    required this.name,
    required this.description,
    required this.provinceId,
    required this.provinceName,
    this.latitude,
    this.longitude,
    this.thumbnailUrl,
    this.temperature,
    this.weatherCondition,
    this.startDate,
    this.endDate,
    required this.createdAt,
    required this.updatedAt,
    required this.userId,
  });

  factory Destination.fromJson(
    Map<String, dynamic> json,
  ) {
    return Destination(
      destinationId:
          json['DestinationId'],
      name:
          json['Name'] ?? '',
      description:
          json['Description'] ?? '',
      provinceId:
          json['ProvinceId'] ?.toString() ?? '',
      provinceName:
          json['ProvinceName'] ?? '',
      latitude:
          json['Latitude'] != null
              ? (json['Latitude']
                      as num)
                  .toDouble()
              : null,
      longitude:
          json['Longitude'] != null
              ? (json['Longitude']
                      as num)
                  .toDouble()
              : null,
      thumbnailUrl:
          json['ThumbnailUrl'],
      temperature:
          json['Temperature'] != null
              ? (json['Temperature']
                      as num)
                  .toDouble()
              : null,
      weatherCondition:
          json['WeatherCondition'],
      startDate:
          json['StartDate'] != null
              ? DateTime.parse(
                  json['StartDate'],
                )
              : null,
      endDate:
          json['EndDate'] != null
              ? DateTime.parse(
                  json['EndDate'],
                )
              : null,
      createdAt:
          DateTime.parse(
        json['CreatedAt'],
      ),
      updatedAt:
          DateTime.parse(
        json['UpdatedAt'],
      ),
      userId:
          json['UserId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'DestinationId':
          destinationId,
      'Name': name,
      'Description':
          description,
      'ProvinceId':
          provinceId,
      'ProvinceName':
          provinceName,
      'Latitude':
          latitude,
      'Longitude':
          longitude,
      'ThumbnailUrl':
          thumbnailUrl,
      'Temperature':
          temperature,
      'WeatherCondition':
          weatherCondition,
      'StartDate':
          startDate
              ?.toIso8601String(),
      'EndDate':
          endDate
              ?.toIso8601String(),
      'CreatedAt':
          createdAt
              .toIso8601String(),
      'UpdatedAt':
          updatedAt
              .toIso8601String(),
      'UserId': userId,
    };
  }
}