import 'package:material_ui/material_ui.dart';
import '../../core/state/settings_controller.dart';
import '../../core/theme/app_colors.dart';
import '../../data/repositories/first_aid_repository.dart';
import '../widgets/first_spark_logo.dart';
import 'onboarding_screen.dart';
import 'warnings_safety_screen.dart';

/// Settings screen with persisted Dark Mode, Text Size scaling, About, Privacy, and Version.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.settingsController,
  });

  final SettingsController settingsController;

  static const String appVersion = '1.0.0 (Build 1)';

  void _showAboutDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            FirstSparkLogo(size: 36, lightBackground: true),
            SizedBox(width: 10),
            Text('About FirstSpark'),
          ],
        ),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '"A Small Spark of Knowledge, A Big Step Towards Safety."',
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
              SizedBox(height: 12),
              Text(
                'FirstSpark is a public safety and first-aid assistant built to help bystanders act calmly and safely during common injuries and urgent situations.',
              ),
              SizedBox(height: 10),
              Text(
                'Guidance aligns with recognised first-aid principles from organisations such as the Red Cross and NHS.',
              ),
              SizedBox(height: 10),
              Text(
                FirstAidRepository.medicalDisclaimer,
                style: TextStyle(fontSize: 12.5),
              ),
            ],
          ),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showPrivacyDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Privacy Information'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Your privacy and offline reliability come first:',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 10),
              Text(
                '• All first-aid guides and emergency instructions are stored locally on your device for offline access.',
              ),
              SizedBox(height: 6),
              Text(
                '• FirstSpark does not collect, sell, or upload personal health information, location history, or analytics.',
              ),
              SizedBox(height: 6),
              Text(
                '• Only your display preferences (dark mode, text size, and onboarding status) are saved locally on your device.',
              ),
              SizedBox(height: 6),
              Text(
                '• Emergency calls open your device\'s native phone dialer only after your explicit confirmation.',
              ),
            ],
          ),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Got It'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = settingsController.isDarkMode;
    final textScale = settingsController.textScale;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          // Appearance & Accessibility Section
          Text(
            'Display & Accessibility',
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.secondary,
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  secondary: Icon(
                    isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                    color: AppColors.medicalBlue,
                  ),
                  title: const Text('Dark Mode'),
                  subtitle: const Text(
                    'Reduce glare in low-light environments',
                  ),
                  value: isDark,
                  onChanged: settingsController.setDarkMode,
                ),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.text_fields_rounded,
                            color: AppColors.medicalBlue,
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              'Text Size (${(textScale * 100).round()}%)',
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                          TextButton(
                            onPressed: (textScale - 1.0).abs() > 0.01
                                ? settingsController.resetTextScale
                                : null,
                            child: const Text('Reset'),
                          ),
                        ],
                      ),
                      Slider(
                        value: textScale,
                        min: SettingsController.minTextScale,
                        max: SettingsController.maxTextScale,
                        divisions: 11,
                        label: '${(textScale * 100).round()}%',
                        onChanged: settingsController.setTextScale,
                      ),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'Preview: Cool burns under running water for at least 20 minutes.',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Guidance & Safety Section
          Text(
            'Safety & Help',
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.secondary,
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.warning_amber_rounded,
                    color: AppColors.warningAmberDark,
                  ),
                  title: const Text('Warnings & Safety Reference'),
                  subtitle: const Text(
                    'Common mistakes, unsafe actions & red flags',
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const WarningsSafetyScreen(),
                      ),
                    );
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(
                    Icons.slideshow_rounded,
                    color: AppColors.medicalBlue,
                  ),
                  title: const Text('View App Introduction'),
                  subtitle: const Text('Replay the FirstSpark onboarding guide'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => OnboardingScreen(
                          settingsController: settingsController,
                          isReplay: true,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Application Info Section
          Text(
            'Application Information',
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.secondary,
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.info_outline_rounded,
                    color: AppColors.medicalBlue,
                  ),
                  title: const Text('About FirstSpark'),
                  subtitle: const Text(
                    'Purpose, medical sources & safety disclaimer',
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _showAboutDialog(context),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(
                    Icons.privacy_tip_outlined,
                    color: AppColors.successGreen,
                  ),
                  title: const Text('Privacy Information'),
                  subtitle: const Text('Offline storage & zero tracking'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => _showPrivacyDialog(context),
                ),
                const Divider(height: 1),
                const ListTile(
                  leading: Icon(
                    Icons.verified_outlined,
                    color: AppColors.navyBlue,
                  ),
                  title: Text('App Version'),
                  subtitle: Text(appVersion),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
