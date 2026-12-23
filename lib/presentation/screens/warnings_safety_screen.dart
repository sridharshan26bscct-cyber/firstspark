import 'package:material_ui/material_ui.dart';
import '../../core/services/emergency_service.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/first_aid_models.dart';
import '../../data/repositories/first_aid_repository.dart';

/// Warning and Safety Reference screen highlighting red-flag symptoms,
/// common first-aid mistakes, and unsafe actions to avoid.
class WarningsSafetyScreen extends StatefulWidget {
  const WarningsSafetyScreen({super.key});

  @override
  State<WarningsSafetyScreen> createState() => _WarningsSafetyScreenState();
}

class _WarningsSafetyScreenState extends State<WarningsSafetyScreen> {
  SafetyWarningType? _selectedType;

  String _typeLabel(SafetyWarningType type) {
    switch (type) {
      case SafetyWarningType.redFlagSign:
        return 'Call 112 Immediately';
      case SafetyWarningType.commonMistake:
        return 'Common Mistake';
      case SafetyWarningType.unsafeAction:
        return 'Unsafe Action';
    }
  }

  Color _typeColor(SafetyWarningType type) {
    switch (type) {
      case SafetyWarningType.redFlagSign:
        return AppColors.emergencyRed;
      case SafetyWarningType.commonMistake:
        return AppColors.warningAmberDark;
      case SafetyWarningType.unsafeAction:
        return const Color(0xFFD94A4A);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final items = _selectedType == null
        ? FirstAidRepository.safetyWarnings
        : FirstAidRepository.safetyWarnings
            .where((item) => item.type == _selectedType)
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Warnings & Safety'),
        actions: [
          TextButton.icon(
            style: TextButton.styleFrom(
              foregroundColor: AppColors.emergencyRed,
            ),
            onPressed: () => EmergencyService.confirmAndCall(context),
            icon: const Icon(Icons.call_rounded, size: 18),
            label: const Text(
              '112',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF3A1A1F) : AppColors.softRedTint,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.emergencyRed.withValues(alpha: 0.4),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.medical_information_rounded,
                    color: AppColors.emergencyRed,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      FirstAidRepository.medicalDisclaimer,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontSize: 13,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
            child: Row(
              children: [
                ChoiceChip(
                  label: const Text('All'),
                  selected: _selectedType == null,
                  onSelected: (_) => setState(() => _selectedType = null),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Immediate 112 Signs'),
                  selected: _selectedType == SafetyWarningType.redFlagSign,
                  onSelected: (_) => setState(
                    () => _selectedType = SafetyWarningType.redFlagSign,
                  ),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Common Mistakes'),
                  selected: _selectedType == SafetyWarningType.commonMistake,
                  onSelected: (_) => setState(
                    () => _selectedType = SafetyWarningType.commonMistake,
                  ),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Unsafe Actions'),
                  selected: _selectedType == SafetyWarningType.unsafeAction,
                  onSelected: (_) => setState(
                    () => _selectedType = SafetyWarningType.unsafeAction,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = items[index];
                final badgeColor = _typeColor(item.type);

                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: badgeColor.withValues(
                                  alpha: isDark ? 0.24 : 0.12,
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                item.icon,
                                color: badgeColor,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: badgeColor.withValues(
                                  alpha: isDark ? 0.24 : 0.12,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                _typeLabel(item.type),
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: isDark ? Colors.white : badgeColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          item.title,
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item.description,
                          style: theme.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 10),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.darkCard
                                : AppColors.softGreenTint,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.check_circle_rounded,
                                color: AppColors.successGreen,
                                size: 18,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Safe action: ${item.safeAlternative}',
                                  style: theme.textTheme.bodyLarge?.copyWith(
                                    fontSize: 13.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
