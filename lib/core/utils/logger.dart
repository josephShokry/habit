import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:habit/core/utils/user_identity.dart';
import 'package:logger/logger.dart';
import 'package:http/http.dart' as http;

const _googleSheetsEndpoint = 'https://script.google.com/macros/s/AKfycbzqHkZC56v2PHqoBSpwqCRkHuHHpry_NaxDsGXTaZo6MTndsmZZ5M21EuVTkKH-8I3pHQ/exec';

class ProductionLogFilter extends LogFilter {
  @override
  bool shouldLog(LogEvent event) {
    if (kReleaseMode) {
      // Allow info and above (not just warnings)
      return event.level.index >= Level.info.index;
    }
    return true;
  }
}

class GoogleSheetsOutput extends LogOutput {
  @override
  void output(OutputEvent event) {
    for (var line in event.lines) {
      // Don't await - but ensure it runs
      _sendToSheets(line, event.level).catchError((e) {
        if (kDebugMode) print('Log send failed: $e');
      });
    }
  }

  Future<void> _sendToSheets(String message, Level level) async {
    try {
      final index = message.indexOf(':');
      if (index == -1) return;

      final data = {
        'timestamp': DateTime.now().toIso8601String(),
        'user_id': await UserIdentity.getId(),
        'eventType': message.substring(0, index).trim(),
        'message': message.substring(index + 1).trim(),
        'platform': Platform.isAndroid ? 'android' : 'ios',
      };

      final response = await http.post(
        Uri.parse(_googleSheetsEndpoint),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(data),
      ).timeout(Duration(seconds: 10));

      // Log failures in debug mode
      if (kDebugMode && response.statusCode != 200) {
        print('Sheet log failed: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      if (kDebugMode) print('Logger error: $e');
    }
  }
}

final logger = Logger(
  filter: ProductionLogFilter(),
  printer: PrettyPrinter(
    methodCount: 0,
    errorMethodCount: 0,
    lineLength: 0,
    colors: false,
    printEmojis: false,
    printTime: false,
    noBoxingByDefault: true
  ),
  output: MultiOutput([
    ConsoleOutput(),
    GoogleSheetsOutput()
  ]),
);