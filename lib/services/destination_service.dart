import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mime/mime.dart';

import '../models/create_destination_request.dart';
import '../models/destination.dart';
import '../utils/storage.dart';
import 'api_service.dart';

class DestinationService {
  final String baseUrl = "http://localhost:3000/api";

  Future<List<Destination>>
    getDestinations() async {
      final response =
          await ApiService.dio.get(
        '/destinations',
      );

      return (response.data as List)
          .map(
            (e) =>
                Destination.fromJson(
              e,
            ),
          )
          .toList();
    }

  Future<Map<String, dynamic>> createDestination(CreateDestinationRequest req) async {
    try {
      final uri = Uri.parse("$baseUrl/destinations");

      final request = http.MultipartRequest("POST", uri);

      // Get and add bearer token
      final token = await Storage.getToken();
      if (token != null) {
        request.headers['Authorization'] = 'Bearer $token';
      }

      // TEXT FIELDS
      request.fields['name'] = req.name;
      request.fields['description'] = req.description;
      request.fields['provinceId'] = req.provinceId;
      request.fields['provinceName'] = req.provinceName;

      if (req.startDate != null) {
        request.fields['startDate'] = req.startDate!;
      }

      if (req.endDate != null) {
        request.fields['endDate'] = req.endDate!;
      }

      // FILE UPLOAD (thumbnail) - works on both web and mobile
      print("🔍 DEBUG: thumbnailFile is null: ${req.thumbnailFile == null}");
      
      if (req.thumbnailFile != null) {
        final xFile = req.thumbnailFile!;
        print("🔍 DEBUG: XFile name: ${xFile.name}");
        
        // Read file bytes
        final bytes = await xFile.readAsBytes();
        print("🔍 DEBUG: File size: ${bytes.length} bytes");
        
        // Get MIME type
        final mimeType = lookupMimeType(xFile.path);
        print("🔍 DEBUG: MIME type: $mimeType");

        // Add file from bytes
        request.files.add(
          http.MultipartFile.fromBytes(
            'thumbnail',
            bytes,
            filename: xFile.name,
            contentType: mimeType != null
                ? MediaType.parse(mimeType)
                : MediaType('application', 'octet-stream'),
          ),
        );
        print("✅ DEBUG: File added to request");
      } else {
        print("❌ DEBUG: No file to upload");
      }

      print("📤 DEBUG: Sending request with ${request.fields.length} fields and ${request.files.length} files");
      
      final response = await request.send();
      final responseBody = await response.stream.bytesToString();

      // Parse JSON response
      final responseData = jsonDecode(responseBody) as Map<String, dynamic>;

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception(
          responseData['message'] ?? "Failed to create destination"
        );
      }

      return responseData;
    } catch (e) {
      throw Exception("Create destination error: $e");
    }
  }
}