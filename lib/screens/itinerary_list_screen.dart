import 'package:flutter/material.dart';

import '../models/destination.dart';
import '../models/itinerary.dart';
import '../services/itinerary_service.dart';

import 'itinerary_create_screen.dart';

class ItineraryListScreen
    extends StatefulWidget {

  final Destination destination;

  const ItineraryListScreen({
    super.key,
    required this.destination,
  });

  @override
  State<ItineraryListScreen>
      createState() =>
          _ItineraryListScreenState();
}

class _ItineraryListScreenState
    extends State<
        ItineraryListScreen> {

  final service =
      ItineraryService();

  List<Itinerary> items = [];
  bool loading = false;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    setState(() => loading = true);

    try {
      final data =
          await service
              .getItineraries(
            widget.destination
                .destinationId,
          );

      setState(() {
        items = data;
      });
    } catch (e) {
      if (!mounted) return;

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

    setState(() => loading = false);
  }

  @override
  Widget build(
      BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text(
          widget.destination
              .name,
        ),
      ),
      body: loading
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : items.isEmpty
              ? const Center(
                  child: Text(
                    'No itineraries found',
                  ),
                )
              : ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (_, index) {
                    final item =
                        items[index];

                    return Card(
                      margin:
                          const EdgeInsets
                              .all(8),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                        children: [
                          // IMAGE
                          Container(
                            width:
                                double
                                    .infinity,
                            height: 150,
                            color: Colors
                                .grey[300],
                            child: item
                                        .captureImage !=
                                    null
                                ? Image
                                    .network(
                                  item
                                      .captureImage!,
                                  fit: BoxFit
                                      .cover,
                                  errorBuilder:
                                      (_,
                                          __,
                                          ___) =>
                                          const Icon(
                                    Icons
                                        .image_not_supported,
                                  ),
                                )
                                : const Icon(
                                    Icons
                                        .image_not_supported,
                                  ),
                          ),
                          Padding(
                            padding:
                                const EdgeInsets
                                    .all(12),
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,
                              children: [
                                Text(
                                  item
                                      .locationName,
                                  style:
                                      const TextStyle(
                                    fontSize:
                                        16,
                                    fontWeight:
                                        FontWeight
                                            .bold,
                                  ),
                                ),
                                const SizedBox(
                                  height: 4,
                                ),
                                Text(
                                  "Lat: ${item.latitude.toStringAsFixed(2)}, Lng: ${item.longitude.toStringAsFixed(2)}",
                                  style:
                                      TextStyle(
                                    fontSize:
                                        12,
                                    color: Colors
                                        .grey[600],
                                  ),
                                ),
                                const SizedBox(
                                  height: 8,
                                ),
                                if (item
                                        .createdAt !=
                                    null)
                                  Text(
                                    "Created: ${item.createdAt.toString().split(' ')[0]}",
                                    style:
                                        TextStyle(
                                      fontSize:
                                          12,
                                      color: Colors
                                          .grey[500],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
      floatingActionButton:
          FloatingActionButton(
        child:
            const Icon(
          Icons.add,
        ),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  ItineraryCreateScreen(
                    destination: widget
                        .destination,
                  ),
            ),
          );

          load();
        },
      ),
    );
  }
}