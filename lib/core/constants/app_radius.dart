/// Binsik-Digital Border Radius System
import 'package:flutter/material.dart';

class AppRadius {
  AppRadius._(); // Private constructor

  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;

  static BorderRadius circular(double radius) => BorderRadius.circular(radius);
  static BorderRadius circularSm = BorderRadius.circular(sm);
  static BorderRadius circularMd = BorderRadius.circular(md);
  static BorderRadius circularLg = BorderRadius.circular(lg);
  static BorderRadius circularXl = BorderRadius.circular(xl);
}
