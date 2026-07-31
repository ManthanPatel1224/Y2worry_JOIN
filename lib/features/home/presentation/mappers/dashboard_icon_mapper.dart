import 'package:flutter/material.dart';

class DashboardIconMapper {
  DashboardIconMapper._();

  static const Map<String, IconData> _icons = {
    'today_appointments': Icons.calendar_today,
    'total_patients': Icons.people_alt_outlined,
    'monthly_earning': Icons.currency_rupee,
    'rating': Icons.star_outline,
  };

  static IconData fromKey(String key) {
    return _icons[key] ?? Icons.dashboard_outlined;
  }
}