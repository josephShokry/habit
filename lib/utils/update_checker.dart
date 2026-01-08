import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:habit/l10n/app_localizations.dart';

class UpdateChecker {
  UpdateChecker._(); // prevent instantiation

  /// Call this ONCE at app startup
  static Future<void> check(BuildContext context) async {
    try {
      // 1️⃣ Current app version
      final packageInfo = await PackageInfo.fromPlatform();
      final currentVersion = packageInfo.version;

      // 2️⃣ Fetch remote version
      final response = await http.get(
        Uri.parse('https://josephshokry.github.io/habit-landing/version.json'),
      );

      if (response.statusCode != 200) return;

      final data = json.decode(response.body);
      final latestVersion = data['version'];
      final downloadUrl = data['url'];

      // 3️⃣ Compare versions
      if (_isNewer(latestVersion, currentVersion)) {
        _showDialog(context, downloadUrl);
      }
    } catch (_) {
      // Fail silently
    }
  }

  // ---------------- PRIVATE HELPERS ----------------

  static bool _isNewer(String latest, String current) {
    final l = latest.split('.').map(int.parse).toList();
    final c = current.split('.').map(int.parse).toList();

    for (int i = 0; i < l.length; i++) {
      if (l[i] > c[i]) return true;
      if (l[i] < c[i]) return false;
    }
    return false;
  }

  static void _showDialog(BuildContext context, String url) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: Text(AppLocalizations.of(context)!.updateAvailableTitle),
        content: Text(AppLocalizations.of(context)!.updateAvailableMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppLocalizations.of(context)!.later),
          ),
          ElevatedButton(
            onPressed: () async {
              final uri = Uri.parse(url);
              if (await canLaunchUrl(uri)) {
                await launchUrl(uri, mode: LaunchMode.externalApplication);
              }
            },
            child: Text(AppLocalizations.of(context)!.update),
          ),
        ],
      ),
    );
  }
}
