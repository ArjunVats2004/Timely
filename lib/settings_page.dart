import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme_provider.dart';
import 'custom_color_picker.dart';
import 'alarm_page.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final bgColor = themeProvider.backgroundColor;
    final textColor = themeProvider.textColor;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: Text(
          'Settings & Themes',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: textColor),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: textColor),
        // actions: [
        //   IconButton(
        //     tooltip: 'Configure Alarm',
        //     icon: Icon(Icons.alarm, color: textColor),
        //     onPressed: () {
        //       Navigator.of(context).push(
        //         MaterialPageRoute(builder: (_) => const AlarmPage()),
        //       );
        //     },
        //   ),
        //   const SizedBox(width: 8),
        // ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Premium Card for Background Color
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: textColor.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: textColor.withOpacity(0.12), width: 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.format_paint, color: textColor.withOpacity(0.8), size: 20),
                        const SizedBox(width: 8),
                        Text(
                          'Background Theme',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: textColor.withOpacity(0.9),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    CustomColorPicker(
                      selectedColor: themeProvider.backgroundColor,
                      onColorSelected: (color) => themeProvider.setBackgroundColor(color),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Premium Card for Text Color
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: textColor.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: textColor.withOpacity(0.12), width: 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.text_fields, color: textColor.withOpacity(0.8), size: 20),
                        const SizedBox(width: 8),
                        Text(
                          'Text Color',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: textColor.withOpacity(0.9),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    CustomColorPicker(
                      selectedColor: themeProvider.textColor,
                      onColorSelected: (color) => themeProvider.setTextColor(color),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
