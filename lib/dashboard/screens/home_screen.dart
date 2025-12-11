import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

import '../providers/details_provider.dart';
import '../providers/location_provider.dart';
import '../providers/preferences_provider.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final preferences = ref.watch(preferencesControllerProvider);
    final fontColor = preferences.fontColor;
    final fontSize = preferences.fontSize;
    final bgColor = preferences.bgColor;
    final details = ref.watch(detailsProvider);
    final locationDetails = ref.watch(locationProvider);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "RESUME GENERATOR",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Color(bgColor),
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    padding: const EdgeInsets.all(16.0),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Color(preferences.bgColor),
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                    ),
                    child: details.when(
                      data: (details) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              details['name'].toString(),
                              style: TextStyle(
                                color: Color(fontColor),
                                fontSize: fontSize.toDouble() + 8,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 16),
                            _buildDetailRow("Phone", details['phone'].toString(), fontColor, fontSize.toDouble()),
                            const SizedBox(height: 8),
                            _buildDetailRow("Email", details['email'].toString(), fontColor, fontSize.toDouble()),
                            const SizedBox(height: 8),
                             _buildDetailRow("Twitter", details['twitter'].toString(), fontColor, fontSize.toDouble()),
                            const SizedBox(height: 8),
                            _buildDetailRow("Address", details['address'].toString(), fontColor, fontSize.toDouble()),
                            const SizedBox(height: 24),
                            Text(
                              "Skills",
                              style: TextStyle(
                                color: Color(fontColor),
                                fontSize: fontSize.toDouble() + 4,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            for (final skill in details['skills'])
                              Padding(
                                padding: const EdgeInsets.only(bottom: 4.0),
                                child: Text(
                                  "- $skill",
                                  style: TextStyle(
                                    color: Color(fontColor),
                                    fontSize: fontSize.toDouble(),
                                  ),
                                ),
                              ),
                            const SizedBox(height: 24),
                             Text(
                              "Projects",
                              style: TextStyle(
                                color: Color(fontColor),
                                fontSize: fontSize.toDouble() + 4,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 16),
                            for (final project in details['projects']) ...[
                              Padding(
                                padding: const EdgeInsets.only(bottom: 16.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      project['title'],
                                      style: TextStyle(
                                        color: Color(fontColor),
                                        fontSize: fontSize.toDouble() + 2,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      project['description'],
                                      style: TextStyle(
                                        color: Color(fontColor),
                                        fontSize: fontSize.toDouble(),
                                      ),
                                    ),
                                     const SizedBox(height: 4),
                                    Text(
                                      'Start Date : ${project["startDate"]}',
                                      style: TextStyle(
                                        color: Color(fontColor),
                                        fontSize: fontSize.toDouble(),
                                      ),
                                    ),
                                    Text(
                                      'End Date : ${project["endDate"]}',
                                      style: TextStyle(
                                        color: Color(fontColor),
                                        fontSize: fontSize.toDouble(),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        );
                      },
                      error: (error, _) => Center(child: Text(error.toString(), style: const TextStyle(color: Colors.red))),
                      loading: () => const Center(child: CircularProgressIndicator()),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        ref.read(detailsProvider.notifier).fetchDetails();
                        ref.invalidate(locationProvider);
                      },
                      label: const Text("Regenerate"),
                      icon: const Icon(Icons.refresh),
                       style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        const Text("Font Size:"),
                        Slider(
                          min: 10,
                          max: 30,
                          value: preferences.fontSize.toDouble(),
                           label: preferences.fontSize.toString(),
                          onChanged: (value) {
                            ref.read(preferencesControllerProvider.notifier).changeFontSize(value.toInt());
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            _showColorPicker(context, "Pick Background Color", Color(preferences.bgColor), (color) {
                               ref.read(preferencesControllerProvider.notifier).changeBGColor(color.value);
                            });
                          },
                          child: const Text("Background Color"),
                        ),
                        ElevatedButton(
                          onPressed: () {
                             _showColorPicker(context, "Pick Font Color", Color(preferences.fontColor), (color) {
                               ref.read(preferencesControllerProvider.notifier).changeFontColor(color.value);
                            });
                          },
                          child: const Text("Font Color"),
                        )
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
          Positioned(
            top: 0,
            right: 10,
            child: SafeArea(
              child: locationDetails.when(
                data: (pos) => Container(
                  padding: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    "Latitude: ${pos.latitude.toStringAsFixed(6)}\nLongitude: ${pos.longitude.toStringAsFixed(6)}",
                    textAlign: TextAlign.right,
                    style: const TextStyle(fontSize: 12, color: Colors.white),
                  ),
                ),
                loading: () => const Text(""),
                error: (err, _) => const Text(""),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, int fontColor, double fontSize) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "$label: ",
          style: TextStyle(
            color: Color(fontColor),
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              color: Color(fontColor),
              fontSize: fontSize,
            ),
          ),
        ),
      ],
    );
  }

  void _showColorPicker(BuildContext context, String title, Color initialColor, Function(Color) onColorChanged) {
      showDialog(
      context: context,
      builder: (_) {
        Color tempColor = initialColor;
        return AlertDialog(
          title: Text(title),
          content: SingleChildScrollView(
            child: ColorPicker(
              pickerColor: tempColor,
              onColorChanged: (Color color) {
                tempColor = color;
              },
            ),
          ),
          actions: [
            TextButton(
              child: const Text("Cancel"),
              onPressed: () => Navigator.pop(context),
            ),
            TextButton(
              child: const Text("Save"),
              onPressed: () {
                onColorChanged(tempColor);
                Navigator.pop(context);
              },
            )
          ],
        );
      },
    );
  }
}
