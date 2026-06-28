import 'dart:io';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:typed_data';

import '../models/destination.dart';
import '../services/itinerary_service.dart';

class ItineraryCreateScreen
    extends StatefulWidget {

  final Destination destination;

  const ItineraryCreateScreen({
    super.key,
    required this.destination,
  });

  @override
  State<ItineraryCreateScreen>
      createState() =>
          _ItineraryCreateScreenState();
}

class _ItineraryCreateScreenState
    extends State<
        ItineraryCreateScreen> {

  final locationNameController =
      TextEditingController();

  final service =
      ItineraryService();

  bool loading = false;
  bool gettingLocation = false;
  double? latitude;
  double? longitude;
  XFile? captureImageFile;

  @override
  void initState() {
    super.initState();
    getCurrentLocation();
  }

  Future<void> getCurrentLocation()
      async {
    setState(
        () => gettingLocation = true);

    try {
      // Check permission
      LocationPermission
          permission =
          await Geolocator
              .checkPermission();

      if (permission ==
          LocationPermission
              .denied) {
        permission =
            await Geolocator
                .requestPermission();
      }

      if (permission ==
          LocationPermission
              .denied) {
        throw Exception(
          'Location permission denied',
        );
      }

      if (permission ==
          LocationPermission
              .deniedForever) {
        throw Exception(
          'Location permission denied forever. Please enable in settings.',
        );
      }

      // Get current position
      final position =
          await Geolocator
              .getCurrentPosition(
        desiredAccuracy:
            LocationAccuracy
                .high,
      );

      setState(() {
        latitude =
            position.latitude;
        longitude =
            position.longitude;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger
          .of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            'Error: ${e.toString()}',
          ),
        ),
      );
    }

    setState(
        () => gettingLocation = false);
  }

  Future<void> captureImage()
      async {
    try {
      final picker =
          ImagePicker();
      final pickedFile =
          await picker.pickImage(
        source:
            ImageSource.camera,
      );

      if (pickedFile != null) {
        setState(() {
          captureImageFile =
              pickedFile;
        });
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger
          .of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            'Error: ${e.toString()}',
          ),
        ),
      );
    }
  }

  Future<void> save() async {
    if (locationNameController
        .text
        .isEmpty) {
      ScaffoldMessenger
          .of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Location name is required',
          ),
        ),
      );
      return;
    }

    if (latitude == null ||
        longitude == null) {
      ScaffoldMessenger
          .of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Please get current location first',
          ),
        ),
      );
      return;
    }

    setState(
        () => loading = true);

    try {
      await service
          .createItinerary(
        destinationId: widget
            .destination
            .destinationId,
        locationName:
            locationNameController
                .text,
        latitude: latitude!,
        longitude: longitude!,
        captureImageFile:
            captureImageFile,
      );

      if (!mounted) return;

      Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger
          .of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            e.toString(),
          ),
        ),
      );
    }

    setState(
        () => loading = false);
  }

  @override
  Widget build(
      BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text(
          'Create Itinerary',
        ),
      ),
      body: Padding(
        padding:
            const EdgeInsets.all(16),
        child:
            SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller:
                    locationNameController,
                decoration:
                    const InputDecoration(
                  labelText:
                      'Location Name',
                ),
              ),
              const SizedBox(
                height: 16,
              ),
              // CURRENT LOCATION SECTION
              Container(
                padding:
                    const EdgeInsets
                        .all(12),
                decoration:
                    BoxDecoration(
                  color: Colors
                      .blue
                      .shade50,
                  borderRadius:
                      BorderRadius
                          .circular(
                    8,
                  ),
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                  children: [
                    const Text(
                      'Current Location (GPS)',
                      style:
                          TextStyle(
                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    if (gettingLocation)
                      const Center(
                        child:
                            CircularProgressIndicator(),
                      )
                    else if (latitude !=
                            null &&
                        longitude !=
                            null)
                      Column(
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                        children: [
                          Text(
                            'Latitude: ${latitude!.toStringAsFixed(6)}',
                            style:
                                const TextStyle(
                              fontSize:
                                  14,
                            ),
                          ),
                          const SizedBox(
                            height: 4,
                          ),
                          Text(
                            'Longitude: ${longitude!.toStringAsFixed(6)}',
                            style:
                                const TextStyle(
                              fontSize:
                                  14,
                            ),
                          ),
                        ],
                      )
                    else
                      const Text(
                        'No location yet',
                        style:
                            TextStyle(
                          color:
                              Colors
                                  .red,
                        ),
                      ),
                    const SizedBox(
                      height: 12,
                    ),
                    SizedBox(
                      width:
                          double
                              .infinity,
                      child:
                          ElevatedButton(
                        onPressed:
                            gettingLocation
                                ? null
                                : getCurrentLocation,
                        child: Text(
                          gettingLocation
                              ? "Getting Location..."
                              : "Get Current Location",
                        ),
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(
                height: 16,
              ),
              // CAPTURE IMAGE SECTION
              Container(
                padding:
                    const EdgeInsets
                        .all(12),
                decoration:
                    BoxDecoration(
                  color: Colors
                      .orange
                      .shade50,
                  borderRadius:
                      BorderRadius
                          .circular(
                    8,
                  ),
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                  children: [
                    const Text(
                      'Capture Image',
                      style:
                          TextStyle(
                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    if (captureImageFile !=
                        null)
                      ClipRRect(
                        borderRadius:
                            BorderRadius
                                .circular(
                          8,
                        ),
                        child:
                          FutureBuilder<Uint8List>(
                            future: captureImageFile!.readAsBytes(),
                            builder: (context, snapshot) {
                              if (!snapshot.hasData) {
                                return const SizedBox(
                                  height: 150,
                                  child: Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                );
                              }

                              return ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.memory(
                                  snapshot.data!,
                                  width: double.infinity,
                                  height: 150,
                                  fit: BoxFit.cover,
                                ),
                              );
                            },
                          ),
                      )
                    else
                      Container(
                        width:
                            double
                                .infinity,
                        height: 150,
                        decoration:
                            BoxDecoration(
                          color: Colors
                              .grey[300],
                          borderRadius:
                              BorderRadius
                                  .circular(
                            8,
                          ),
                        ),
                        child:
                            const Icon(
                          Icons
                              .camera_alt,
                          size: 48,
                          color: Colors
                              .grey,
                        ),
                      ),
                    const SizedBox(
                      height: 12,
                    ),
                    SizedBox(
                      width:
                          double
                              .infinity,
                      child:
                          ElevatedButton
                              .icon(
                        onPressed:
                            captureImage,
                        icon:
                            const Icon(
                          Icons
                              .camera_alt,
                        ),
                        label:
                            Text(
                          captureImageFile !=
                                  null
                              ? "Retake Photo"
                              : "Take Photo",
                        ),
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              SizedBox(
                width:
                    double.infinity,
                child:
                    ElevatedButton(
                  onPressed: loading
                      ? null
                      : save,
                  child: Text(
                    loading
                        ? "Saving..."
                        : "Save",
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    locationNameController
        .dispose();

    super.dispose();
  }
}