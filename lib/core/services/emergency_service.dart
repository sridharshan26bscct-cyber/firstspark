import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_colors.dart';

/// Handles emergency call confirmations and launching the device phone dialer.
class EmergencyService {
  EmergencyService._();

  static const String primaryEmergencyNumber = '112';

  /// Shows a confirmation dialog before launching the phone dialer.
  static Future<void> confirmAndCall(
    BuildContext context, {
    String number = primaryEmergencyNumber,
    String serviceName = 'National Emergency Helpline',
  }) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          icon: Container(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(
              color: AppColors.softRedTint,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.call_rounded,
              color: AppColors.emergencyRed,
              size: 30,
            ),
          ),
          title: Text(
            'Call $number?',
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'You are about to open your phone dialer to call $serviceName ($number).',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(dialogContext).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 18,
                      color: AppColors.medicalBlue,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Be ready to share your exact location and the person\'s condition.',
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actionsAlignment: MainAxisAlignment.spaceBetween,
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.emergencyRed,
                foregroundColor: AppColors.white,
              ),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              icon: const Icon(Icons.phone_rounded, size: 18),
              label: Text('Call $number'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !context.mounted) return;
    await _launchDialer(context, number);
  }

  static Future<void> _launchDialer(BuildContext context, String number) async {
    final uri = Uri(scheme: 'tel', path: number);
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        _showDialerFallbackMessage(context, number);
      }
    } catch (_) {
      if (context.mounted) {
        _showDialerFallbackMessage(context, number);
      }
    }
  }

  static void _showDialerFallbackMessage(BuildContext context, String number) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Unable to open phone dialer automatically. Please dial $number manually.',
        ),
        backgroundColor: AppColors.navyBlue,
      ),
    );
  }
}
