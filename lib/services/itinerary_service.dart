import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';

import '../models/itinerary.dart';
import '../utils/storage.dart';
import 'api_service.dart';

class ItineraryService {
  final Dio _dio = ApiService.dio;
  final String baseUrl =
      "http://localhost:3000/api";

  Future<List<Itinerary>>
      getItineraries(
    String destinationId,
  ) async {
    final response =
        await _dio.get(
      '/itineraries/$destinationId',
    );

    return (response.data as List)
        .map(
          (e) =>
              Itinerary.fromJson(e),
        )
        .toList();
  }

  Future<Map<String, dynamic>>
    createItinerary({
      required String destinationId,
      required String locationName,
      required double latitude,
      required double longitude,
      XFile? captureImageFile,
    }) async {
      try {
        final formData = FormData.fromMap({
          'locationName': locationName,
          'latitude': latitude.toString(),
          'longitude': longitude.toString(),
        });

        if (captureImageFile != null) {
          final bytes =
              await captureImageFile.readAsBytes();

          formData.files.add(
            MapEntry(
              'captureImage',
              MultipartFile.fromBytes(
                bytes,
                filename:
                    captureImageFile.name,
              ),
            ),
          );
        }

        final response =
            await _dio.post(
          '/itineraries/$destinationId',
          data: formData,
        );

        return response.data
            as Map<String, dynamic>;
      } on DioException catch (e) {
        throw Exception(
          e.response?.data['message'] ??
              'Failed to create itinerary',
        );
      }
    }
}