import 'package:flutter/material.dart';

import '../models/itinerary.dart';

class ItineraryCard
    extends StatelessWidget {
  const ItineraryCard({
    super.key,
    required this.itinerary,
  });

  final Itinerary itinerary;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin:
          const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      child: Padding(
        padding:
            const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment
                  .start,
          children: [
            Text(
              itinerary.locationName,
              style:
                  const TextStyle(
                fontSize: 18,
                fontWeight:
                    FontWeight.bold,
              ),
            ),
            const SizedBox(
              height: 12,
            ),
            Row(
              children: [
                const Icon(
                  Icons.location_on,
                ),
                const SizedBox(
                  width: 8,
                ),
                Expanded(
                  child: Text(
                    '${itinerary.latitude}, ${itinerary.longitude}',
                  ),
                ),
              ],
            ),
            if (itinerary
                    .captureImage !=
                null)
              Padding(
                padding:
                    const EdgeInsets.only(
                  top: 16,
                ),
                child: ClipRRect(
                  borderRadius:
                      BorderRadius.circular(
                    12,
                  ),
                  child: Image.network(
                    itinerary
                        .captureImage!,
                    height: 180,
                    width:
                        double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}