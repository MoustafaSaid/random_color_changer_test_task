import 'dart:math';
import 'package:flutter/material.dart';

final Random _random = Random();

/// Generates a fully opaque random [Color].
Color generateRandomColor() {
  return Color.fromRGBO(
    _random.nextInt(256),
    _random.nextInt(256),
    _random.nextInt(256),
    1.0,
  );
}

/// Returns either black or white text color for better contrast on
/// the given [backgroundColor].
Color getContrastingTextColor(Color backgroundColor) {
  final double luminance = backgroundColor.computeLuminance();
  return luminance > 0.5 ? Colors.black : Colors.white;
}
