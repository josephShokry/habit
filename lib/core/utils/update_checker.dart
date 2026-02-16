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
        final newFeatures = collectNewUpdates(data: data, currentVersion: currentVersion);
        _showDialog(context, downloadUrl, newFeatures);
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

static void _showDialog(BuildContext context, String url, List<dynamic> newFeatures) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => AlertDialog(
      title: Row(
        children: [
          const Text("🎉 "),
          Expanded(
            child: Text(AppLocalizations.of(context)!.updateAvailableTitle),
          ),
        ],
      ),
      content: SizedBox(
        width: double.maxFinite,
        height: 380, // Fixed height
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppLocalizations.of(context)!.updateAvailableMessage),
            const SizedBox(height: 16),
            const Text(
              "✨ What's New:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            // Scrollable features with fade indicator
            Expanded(
              child: Scrollbar(
                thumbVisibility: true, // Always show scrollbar
                child: ListView.builder(
                  itemCount: newFeatures.length,
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.only(bottom: 8, right: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("• ", style: TextStyle(fontSize: 16)),
                        Expanded(
                          child: Text(
                            newFeatures[index],
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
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
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(AppLocalizations.of(context)!.update),
              const SizedBox(width: 4),
              const Text("🚀"),
            ],
          ),
        ),
      ],
    ),
  );
}

  static List<String> collectNewUpdates({ required Map<String, dynamic> data, required String currentVersion }) {
    final List<String> result = [];
    final updateBlock = data['updates'] ?? {};

    updateBlock.forEach((version, features) {
      if (_isVersionGreater(version, currentVersion)) {
        result.addAll(List<String>.from(features));
      }
    });

    return result;
  }
  
  static bool _isVersionGreater(String v1, String v2) {
    final a = v1.split('.').map(int.parse).toList();
    final b = v2.split('.').map(int.parse).toList();

    for (int i = 0; i < a.length; i++) {
      if (a[i] > b[i]) return true;
      if (a[i] < b[i]) return false;
    }
    return false;
  }
}
