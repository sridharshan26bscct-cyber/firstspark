import 'package:material_ui/material_ui.dart';
import '../../core/services/emergency_service.dart';
import '../../core/theme/app_colors.dart';
import '../../data/repositories/first_aid_repository.dart';
import 'warnings_safety_screen.dart';

/// Dedicated Emergency Assistance tab with 112 calling confirmation and responder guidance.
class EmergencyScreen extends StatefulWidget {
  const EmergencyScreen({super.key});

  @override
  State<EmergencyScreen> createState() => _EmergencyScreenState();
}

class _EmergencyScreenState extends State<EmergencyScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.08).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final contacts = FirstAidRepository.emergencyContacts;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency Assistance'),
        actions: [
          IconButton(
            tooltip: 'Red-Flag Signs',
            icon: const Icon(Icons.warning_amber_rounded),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const WarningsSafetyScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          // Primary 112 Emergency Hero Call Card
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFE65353),
                  Color(0xFFB82E2E),
                ],
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: AppColors.emergencyRed.withValues(alpha: 0.28),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              children: [
                const Text(
                  'INDIA NATIONAL EMERGENCY',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: 16),
                ScaleTransition(
                  scale: _pulseAnimation,
                  child: Material(
                    color: AppColors.white,
                    shape: const CircleBorder(),
                    elevation: 6,
                    child: InkWell(
                      onTap: () => EmergencyService.confirmAndCall(context),
                      customBorder: const CircleBorder(),
                      child: const SizedBox(
                        width: 132,
                        height: 132,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.call_rounded,
                              color: AppColors.emergencyRed,
                              size: 38,
                            ),
                            SizedBox(height: 4),
                            Text(
                              '112',
                              style: TextStyle(
                                color: AppColors.emergencyRed,
                                fontSize: 32,
                                fontWeight: FontWeight.w900,
                                height: 1.0,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'TAP TO CALL',
                              style: TextStyle(
                                color: AppColors.navyBlue,
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'Confirmation is requested before dialing. Use 112 for ambulance, police, or fire assistance anywhere in India.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.94),
                    fontSize: 13.5,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Location & Condition Reminder Card
          Card(
            color: isDark ? AppColors.darkCard : AppColors.lightBlueTint,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_rounded,
                        color: AppColors.medicalBlue,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Share Location & Condition Clearly',
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const _ResponderChecklistRow(
                    number: '1',
                    text:
                        'Exact location: street name, nearby landmark, floor, or GPS pin.',
                  ),
                  const _ResponderChecklistRow(
                    number: '2',
                    text:
                        'Person\'s condition: awake or unresponsive, breathing normally, or bleeding.',
                  ),
                  const _ResponderChecklistRow(
                    number: '3',
                    text:
                        'What happened: burn, choking, fall, allergic reaction, or road accident.',
                  ),
                  const _ResponderChecklistRow(
                    number: '4',
                    text:
                        'Keep your phone line open and stay on speakerphone until told to hang up.',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Instructions to Contact Professional Help
          Text(
            'Helpline Numbers (Tap to Confirm Call)',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 10),
          ...contacts.map((contact) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  leading: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: (contact.isPrimary
                              ? AppColors.emergencyRed
                              : AppColors.medicalBlue)
                          .withValues(alpha: isDark ? 0.24 : 0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      contact.icon,
                      color: contact.isPrimary
                          ? AppColors.emergencyRed
                          : AppColors.medicalBlue,
                    ),
                  ),
                  title: Text(
                    '${contact.number} • ${contact.title}',
                    style: theme.textTheme.titleMedium,
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 3),
                    child: Text(
                      contact.subtitle,
                      style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
                    ),
                  ),
                  trailing: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: contact.isPrimary
                          ? AppColors.emergencyRed
                          : AppColors.navyBlue,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                    ),
                    onPressed: () => EmergencyService.confirmAndCall(
                      context,
                      number: contact.number,
                      serviceName: contact.title,
                    ),
                    child: const Text('Call'),
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 10),

          // Link to Warning & Safety Section
          OutlinedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const WarningsSafetyScreen(),
                ),
              );
            },
            icon: const Icon(Icons.warning_amber_rounded),
            label: const Text('View Life-Threatening Signs & Safety Warnings'),
          ),
          const SizedBox(height: 14),
          Text(
            FirstAidRepository.medicalDisclaimer,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _ResponderChecklistRow extends StatelessWidget {
  const _ResponderChecklistRow({
    required this.number,
    required this.text,
  });

  final String number;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: const BoxDecoration(
              color: AppColors.navyBlue,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: theme.textTheme.bodyLarge?.copyWith(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
