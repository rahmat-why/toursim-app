class Itinerary {
  final String itineraryId;
  final String destinationId;
  final String locationName;
  final double latitude;
  final double longitude;
  final String? captureImage;
  final DateTime? createdAt;

  Itinerary({
    required this.itineraryId,
    required this.destinationId,
    required this.locationName,
    required this.latitude,
    required this.longitude,
    this.captureImage,
    this.createdAt,
  });

  factory Itinerary.fromJson(
    Map<String, dynamic> json,
  ) {
    return Itinerary(
      itineraryId:
          json['ItineraryId'],
      destinationId:
          json['DestinationId'],
      locationName:
          json['LocationName'],
      latitude:
          (json['Latitude'] as num)
              .toDouble(),
      longitude:
          (json['Longitude'] as num)
              .toDouble(),
      captureImage:
          json['CaptureImage'],
      createdAt:
          json['CreatedAt'] != null
              ? DateTime.parse(
                  json['CreatedAt'],
                )
              : null,
    );
  }

  Map<String, dynamic> toCreateJson() {
    return {
      'locationName': locationName,
      'latitude': latitude,
      'longitude': longitude,
      'captureImage': captureImage,
    };
  }
}