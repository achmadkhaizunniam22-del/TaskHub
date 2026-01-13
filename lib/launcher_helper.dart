import 'package:url_launcher/url_launcher.dart';

class LauncherHelper {
  static Future<void> openWhatsApp(String message) async {
    final uri = Uri.parse(
      'https://wa.me/?text=${Uri.encodeComponent(message)}',
    );

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Tidak bisa membuka WhatsApp';
    }
  }

  static Future<void> openEmail({
    required String subject,
    required String body,
  }) async {
    final uri = Uri(
      scheme: 'mailto',
      queryParameters: {'subject': subject, 'body': body},
    );

    if (!await launchUrl(uri)) {
      throw 'Tidak bisa membuka Email';
    }
  }

  static Future<void> openPhone(String phoneNumber) async {
    final uri = Uri(scheme: 'tel', path: phoneNumber);

    if (!await launchUrl(uri)) {
      throw 'Tidak bisa membuka Telepon';
    }
  }
}
