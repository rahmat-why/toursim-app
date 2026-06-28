import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../models/province.dart';
import '../models/weather.dart';
import '../models/create_destination_request.dart';
import '../services/destination_service.dart';
import '../services/province_service.dart';

class DestinationCreateScreen extends StatefulWidget {
  const DestinationCreateScreen({super.key});

  @override
  State<DestinationCreateScreen> createState() =>
      _DestinationCreateScreenState();
}

class _DestinationCreateScreenState extends State<DestinationCreateScreen> {
  final nameController = TextEditingController();
  final descriptionController = TextEditingController();

  final destinationService = DestinationService();
  final provinceService = ProvinceService();

  List<Province> provinces = [];
  Province? selectedProvince;

  bool loading = false;

  DateTime? startDate;
  DateTime? endDate;

  XFile? thumbnailFile;

  Weather? locationWeather; // ✅ FIXED (NO MAP)

  @override
  void initState() {
    super.initState();
    loadProvinces();
  }

  Future<void> loadProvinces() async {
    try {
      final data = await provinceService.getProvinces();
      setState(() => provinces = data);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery);

    if (file != null) {
      setState(() {
        thumbnailFile = file;
      });
    }
  }

  Future<void> pickStartDate() async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      setState(() => startDate = date);
    }
  }

  Future<void> pickEndDate() async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      setState(() => endDate = date);
    }
  }

  Future<void> fetchLocationWeather(int provinceId) async {
    try {
      final result = await provinceService.getLocationWeather(provinceId);

      setState(() {
        locationWeather = result; // ✅ Weather object
      });
    } catch (e) {
      debugPrint("Weather error: $e");
    }
  }

  Future<void> save() async {
    if (selectedProvince == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select province')),
      );
      return;
    }

    setState(() => loading = true);

    try {
      final req = CreateDestinationRequest(
        name: nameController.text,
        description: descriptionController.text,
        provinceId: selectedProvince!.provinceId.toString(),
        provinceName: selectedProvince!.name,
        startDate: startDate?.toIso8601String(),
        endDate: endDate?.toIso8601String(),
        thumbnailFile: thumbnailFile,
      );

      await destinationService.createDestination(req);

      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Destination')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Destination Name',
                ),
              ),

              const SizedBox(height: 16),

              TextField(
                controller: descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                ),
              ),

              const SizedBox(height: 16),

              // START DATE
              Row(
                children: [
                  Expanded(
                    child: Text(
                      startDate == null
                          ? "Start Date"
                          : startDate.toString(),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: pickStartDate,
                    child: const Text("Pick"),
                  )
                ],
              ),

              const SizedBox(height: 10),

              // END DATE
              Row(
                children: [
                  Expanded(
                    child: Text(
                      endDate == null ? "End Date" : endDate.toString(),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: pickEndDate,
                    child: const Text("Pick"),
                  )
                ],
              ),

              const SizedBox(height: 16),

              // IMAGE
              Row(
                children: [
                  thumbnailFile != null
                      ? (kIsWeb
                          ? const Text("Image selected")
                          : Image.file(
                              File(thumbnailFile!.path),
                              width: 80,
                              height: 80,
                            ))
                      : const Text("No image selected"),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: pickImage,
                    child: const Text("Upload Image"),
                  )
                ],
              ),

              const SizedBox(height: 16),

              // PROVINCE
              DropdownButtonFormField<Province>(
                value: selectedProvince,
                decoration: const InputDecoration(labelText: 'Province'),
                items: provinces.map((e) {
                  return DropdownMenuItem(
                    value: e,
                    child: Text(e.name),
                  );
                }).toList(),
                onChanged: (value) async {
                  setState(() {
                    selectedProvince = value;
                    locationWeather = null;
                  });

                  if (value != null) {
                    await fetchLocationWeather(
                      int.tryParse(value.provinceId.toString()) ?? 0,
                    );
                  }
                },
              ),

              const SizedBox(height: 16),

              // WEATHER
              if (locationWeather != null)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Lat: ${locationWeather!.latitude}"),
                      Text("Lng: ${locationWeather!.longitude}"),
                      Text("Temp: ${locationWeather!.temperature}"),
                      Text("Condition: ${locationWeather!.condition}"),
                    ],
                  ),
                ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: loading ? null : save,
                  child: Text(loading ? "Saving..." : "Save"),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}