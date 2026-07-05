import 'package:flutter/material.dart';

class CustomColorPicker extends StatelessWidget {
  final Color selectedColor;
  final ValueChanged<Color> onColorSelected;

  const CustomColorPicker({
    Key? key,
    required this.selectedColor,
    required this.onColorSelected,
  }) : super(key: key);

  // A curated palette of premium colors
  static const List<Color> _palette = [
    Colors.black,
    Colors.white,
    Color(0xFF0F172A), // Dark Slate
    Color(0xFFF8FAFC), // Off white / Light slate
    Color(0xFFE2E8F0), // Cool Grey
    Color(0xFF6366F1), // Premium Indigo
    Color(0xFF3B82F6), // Premium Blue
    Color(0xFF10B981), // Emerald Green
    Color(0xFFF59E0B), // Warm Amber
    Color(0xFFEF4444), // Soft Red
    Color(0xFFEC4899), // Pink Rose
    Color(0xFF8B5CF6), // Royal Violet
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: _palette.map((color) {
        final bool isSelected = color.value == selectedColor.value;
        final bool isLightColor = ThemeData.estimateBrightnessForColor(color) == Brightness.light;
        
        return GestureDetector(
          onTap: () => onColorSelected(color),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected 
                    ? (isLightColor ? Colors.black87 : Colors.white70)
                    : Colors.transparent,
                width: 3.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: isSelected
                ? Center(
                    child: Icon(
                      Icons.check,
                      color: isLightColor ? Colors.black87 : Colors.white,
                      size: 20,
                    ),
                  )
                : null,
          ),
        );
      }).toList(),
    );
  }
}
