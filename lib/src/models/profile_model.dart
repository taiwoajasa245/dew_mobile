import 'package:flutter/material.dart';

class MenuItem {
  final IconData icon;
  final String label;
  final String? subtitle;
  final Color color;

  const MenuItem({
    required this.icon,
    required this.label,
    this.subtitle,
    required this.color,
  });
}

class Stat {
  final String value;
  final String label;

  const Stat({required this.value, required this.label});
}

class ToggleItem {
  final IconData icon;
  final String label;
  final String subtitle;
  final Color color;

  const ToggleItem({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.color,
  });
}

