import 'package:flutter/material.dart';

import '../models/weather.dart';

class WeatherCard
    extends StatelessWidget {
  const WeatherCard({
    super.key,
    required this.weather,
  });

  final Weather weather;

  IconData getWeatherIcon() {
    final condition =
        weather.condition.toLowerCase();

    if (condition.contains(
      'rain',
    )) {
      return Icons.thunderstorm;
    }

    if (condition.contains(
      'cloud',
    )) {
      return Icons.cloud;
    }

    if (condition.contains(
      'sun',
    )) {
      return Icons.wb_sunny;
    }

    return Icons.wb_cloudy;
  }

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
            const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(
              getWeatherIcon(),
              size: 60,
            ),
            const SizedBox(
              height: 16,
            ),
            Text(
              weather.condition,
              style:
                  const TextStyle(
                fontSize: 22,
                fontWeight:
                    FontWeight.bold,
              ),
            ),
            const SizedBox(
              height: 8,
            ),
            Text(
              '${weather.temperature} °C',
              style:
                  const TextStyle(
                fontSize: 18,
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            Row(
              mainAxisAlignment:
                  MainAxisAlignment
                      .spaceEvenly,
              children: [
                Column(
                  children: [
                    const Text(
                      'Temperature',
                    ),
                    Text(
                      weather
                          .temperatureStatus,
                    ),
                  ],
                ),
                Column(
                  children: [
                    const Text(
                      'Humidity',
                    ),
                    Text(
                      weather
                          .humidityStatus,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}