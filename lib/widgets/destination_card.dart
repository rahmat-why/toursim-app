import 'package:flutter/material.dart';

import '../models/destination.dart';

class DestinationCard
    extends StatelessWidget {
  const DestinationCard({
    super.key,
    required this.destination,
    required this.onTap,
  });

  final Destination destination;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin:
          const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius:
            BorderRadius.circular(12),
        child: Padding(
          padding:
              const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 70,
                height: 70,
                decoration:
                    BoxDecoration(
                  borderRadius:
                      BorderRadius.circular(
                    12,
                  ),
                  color:
                      Colors.grey.shade300,
                  image:
                      destination
                                  .thumbnailUrl !=
                              null
                          ? DecorationImage(
                              image:
                                  NetworkImage(
                                destination
                                    .thumbnailUrl!,
                              ),
                              fit:
                                  BoxFit.cover,
                            )
                          : null,
                ),
                child:
                    destination
                                .thumbnailUrl ==
                            null
                        ? const Icon(
                            Icons
                                .place,
                            size: 40,
                          )
                        : null,
              ),
              const SizedBox(
                width: 16,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                  children: [
                    Text(
                      destination.name,
                      style:
                          const TextStyle(
                        fontSize: 18,
                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                    ),
                    const SizedBox(
                      height: 6,
                    ),
                    Text(
                      destination
                          .provinceName,
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons
                    .arrow_forward_ios,
              )
            ],
          ),
        ),
      ),
    );
  }
}