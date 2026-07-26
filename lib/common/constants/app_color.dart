import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF2563EB);
  static const Color secondary = Color(0xFF64748B);
  static const Color success = Color(0xFF16A34A);
  static const Color danger = Color(0xFFDC2626);
  static const Color warning = Color(0xFFF59E0B);
  static const Color background = Color(0xFFF8FAFC);
  static const Color scaffold = Color(0xFFE1E1E1);
  static const Color defaultText = Color(0xFF2C2C2C);
  static const Color textTitle = Color(0xFF1C1C1C);
  static const Color textBody = Color(0xFF9D9D9D);

  static Color statusColor(String status) {
    switch (status) {
      case 'Queue':
        return Colors.grey;
      case 'In Progress':
        return Colors.blue;
      case 'Submitted':
        return Colors.orange;
      case 'Review':
        return Colors.purple;
      case 'Approved':
        return Colors.green;
      case 'Rejected':
        return Colors.red;
      default:
        return Colors.black;
    }
  }
}
