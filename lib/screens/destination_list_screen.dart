import 'package:flutter/material.dart';

import '../models/destination.dart';
import '../services/auth_service.dart';
import '../services/destination_service.dart';

import 'destination_create_screen.dart';
import 'itinerary_list_screen.dart';
import 'login_screen.dart';

class DestinationListScreen
    extends StatefulWidget {
  const DestinationListScreen({
    super.key,
  });

  @override
  State<DestinationListScreen>
      createState() =>
          _DestinationListScreenState();
}

class _DestinationListScreenState
    extends State<
        DestinationListScreen> {

  final service =
      DestinationService();

  List<Destination> items = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final data =
        await service
            .getDestinations();

    setState(() {
      items = data;
    });
  }

  Future<void> logout() async {
    await AuthService()
        .logout();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const LoginScreen(),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(
      BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text(
          'Destinations',
        ),
        actions: [
          IconButton(
            onPressed:
                logout,
            icon:
                const Icon(
              Icons.logout,
            ),
          )
        ],
      ),
      body: ListView.builder(
        itemCount:
            items.length,
        itemBuilder:
            (_, index) {
          final item =
              items[index];

          return Card(
            margin: const EdgeInsets.all(8),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ItineraryListScreen(
                      destination:
                          item,
                    ),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // THUMBNAIL
                  Container(
                    width: double.infinity,
                    height: 200,
                    color: Colors.grey[300],
                    child: item.thumbnailUrl != null
                        ? Image.network(
                            item.thumbnailUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) =>
                                const Icon(Icons.image_not_supported),
                          )
                        : const Icon(Icons.image_not_supported),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // NAME & PROVINCE
                        Text(
                          item.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.provinceName,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 12),
                        // DATES
                        Row(
                          children: [
                            const Icon(Icons.calendar_today, size: 16),
                            const SizedBox(width: 4),
                            Text(
                              item.startDate != null
                                  ? item.startDate!.toString().split(' ')[0]
                                  : "N/A",
                              style: const TextStyle(fontSize: 12),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              "to",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              item.endDate != null
                                  ? item.endDate!.toString().split(' ')[0]
                                  : "N/A",
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        // WEATHER & TEMPERATURE
                        Row(
                          children: [
                            const Icon(Icons.cloud, size: 16),
                            const SizedBox(width: 4),
                            Text(
                              item.weatherCondition ?? "N/A",
                              style: const TextStyle(fontSize: 12),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              "${item.temperature?.toStringAsFixed(1) ?? "N/A"}°C",
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        // LOCATION
                        Row(
                          children: [
                            const Icon(Icons.location_on, size: 16),
                            const SizedBox(width: 4),
                            Text(
                              item.latitude != null
                                  ? "${item.latitude!.toStringAsFixed(2)}, ${item.longitude?.toStringAsFixed(2) ?? "N/A"}"
                                  : "N/A",
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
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
                  const DestinationCreateScreen(),
            ),
          );

          load();
        },
      ),
    );
  }
}