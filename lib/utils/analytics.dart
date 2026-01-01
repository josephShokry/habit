
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class Analytics {
  // Replace with your Google Apps Script URL
  static const String _endpoint = 'https://script.google.com/macros/s/AKfycbzqHkZC56v2PHqoBSpwqCRkHuHHpry_NaxDsGXTaZo6MTndsmZZ5M21EuVTkKH-8I3pHQ/exec';
  
  /// Log app open event (call this on app startup)
  static Future<void> logAppOpen() async {
    try {
      // Check if already logged today
      final prefs = await SharedPreferences.getInstance();
      final today = DateTime.now().toIso8601String().split('T')[0]; // YYYY-MM-DD
      
      // Prepare data
      final data = {
        'timestamp': DateTime.now().toIso8601String(),
        'eventType': 'app_open',
        'platform': Platform.isAndroid ? 'android' : 'ios',
      };
      
      // Send to Google Sheets
      await http.post(
        Uri.parse(_endpoint),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(data),
      );
      
      // Save that we logged today
      await prefs.setString('last_log_date', today);
      
      print('App open logged successfully');
    } catch (e) {
      print('Analytics error: $e');
      // Fail silently - don't interrupt user experience
    }
  }
}