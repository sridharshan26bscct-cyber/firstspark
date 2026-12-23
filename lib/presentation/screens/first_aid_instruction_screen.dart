import 'package:material_ui/material_ui.dart';
import '../../core/services/emergency_service.dart';
import '../../core/state/settings_controller.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/first_aid_models.dart';
import '../../data/repositories/first_aid_repository.dart';

/// Detailed first-aid instruction screen featuring interactive step-by-step
/// Previous/Next navigation with a progress indicator alongside complete medical safety guidance.
class FirstAidInstructionScreen extends StatefulWidget {
  const FirstAidInstructionScreen({
    super.key,
    required this.category,
    required this.settingsController,
  });

  final InjuryCategory category;
  final SettingsController settingsController;

  @override
  State<FirstAidInstructionScreen> createState() =>
      _FirstAidInstructionScreenState();
}

class _FirstAidInstructionScreenState extends State<FirstAidInstructionScreen> {
  int _currentStepIndex = 0;

  void _previousStep() {
    if (_currentStepIndex > 0) {
      setState(() => _currentStepIndex--);
    }
  }

  void _nextStep() {
    if (_currentStepIndex < widget.category.steps.length - 1) {
      setState(() => _currentStepIndex++);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final category = widget.category;
    final steps = category.steps;
    final activeStep = steps[_currentStepIndex];
    final progress = (_currentStepIndex + 1) / steps.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(category.title),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: TextButton.icon(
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
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          // Overview Card (Description & Urgency)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: category.accentColor.withValues(
                            alpha: isDark ? 0.24 : 0.12,
                          ),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          category.icon,
                          color: category.accentColor,
                          size: 26,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: category.accentColor.withValues(
                                  alpha: isDark ? 0.24 : 0.12,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                category.urgencyLevel.label,
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: isDark
                                      ? Colors.white
                                      : category.accentColor,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              category.subtitle,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    category.description,
                    style: theme.textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Interactive Step-by-Step Instructions with Progress Indicator & Prev/Next
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(
                color: AppColors.medicalBlue.withValues(alpha: 0.45),
                width: 1.5,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Step-by-Step First Aid',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: theme.colorScheme.secondary,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'Step ${_currentStepIndex + 1} of ${steps.length}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: theme.colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor: theme.colorScheme.surfaceContainerHighest,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.medicalBlue,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Animated Step Content
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    child: Column(
                      key: ValueKey<int>(_currentStepIndex),
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: AppColors.navyBlue,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Text(
                                  '${activeStep.stepNumber}',
                                  style: const TextStyle(
                                    color: AppColors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  activeStep.title,
                                  style: theme.textTheme.titleLarge,
                                ),
                              ),
                            ),
                            Icon(
                              activeStep.icon,
                              color: AppColors.medicalBlue,
                              size: 26,
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          activeStep.instruction,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontSize: 15.5,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.darkCard
                                : AppColors.lightBlueBackground,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.lightbulb_outline_rounded,
                                color: AppColors.medicalBlue,
                                size: 18,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  activeStep.tip,
                                  style: theme.textTheme.bodyMedium?.copyWith(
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
                  const SizedBox(height: 16),

                  // Step Dots for Quick Jump
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(steps.length, (index) {
                      final selected = index == _currentStepIndex;
                      return GestureDetector(
                        onTap: () => setState(() => _currentStepIndex = index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: selected ? 22 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: selected
                                ? AppColors.medicalBlue
                                : theme.colorScheme.outline,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 16),

                  // Previous & Next Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed:
                              _currentStepIndex > 0 ? _previousStep : null,
                          icon: const Icon(Icons.arrow_back_rounded, size: 18),
                          label: const Text('Previous'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: _currentStepIndex < steps.length - 1
                              ? _nextStep
                              : null,
                          icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                          label: Text(
                            _currentStepIndex < steps.length - 1
                                ? 'Next Step'
                                : 'All Done',
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Immediate First-Aid Actions
          _BulletSectionCard(
            title: 'Immediate First-Aid Actions',
            icon: Icons.bolt_rounded,
            accentColor: AppColors.medicalBlue,
            items: category.immediateActions,
          ),
          const SizedBox(height: 14),

          // Common Warning Signs
          _BulletSectionCard(
            title: 'Common Warning Signs',
            icon: Icons.visibility_rounded,
            accentColor: AppColors.warningAmberDark,
            items: category.warningSigns,
          ),
          const SizedBox(height: 14),

          // Important Safety Precautions
          _BulletSectionCard(
            title: 'Important Safety Precautions',
            icon: Icons.verified_user_rounded,
            accentColor: AppColors.successGreen,
            items: category.safetyPrecautions,
          ),
          const SizedBox(height: 14),

          // Actions That Must Be Avoided
          _BulletSectionCard(
            title: 'Actions That Must Be Avoided',
            icon: Icons.do_not_disturb_on_rounded,
            accentColor: AppColors.emergencyRed,
            items: category.thingsToAvoid,
            highlightTint:
                isDark ? const Color(0xFF33181C) : AppColors.softRedTint,
          ),
          const SizedBox(height: 14),

          // Signs Requiring Professional Medical Attention
          _BulletSectionCard(
            title: 'When to Seek Medical Attention',
            icon: Icons.local_hospital_rounded,
            accentColor: AppColors.navyBlue,
            items: category.seekMedicalAttention,
          ),
          const SizedBox(height: 16),

          // Emergency Help Prompt
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF3D191E) : AppColors.softRedTint,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: AppColors.emergencyRed.withValues(alpha: 0.5),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(
                      Icons.emergency_rounded,
                      color: AppColors.emergencyRed,
                      size: 24,
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Emergency Help Prompt',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: AppColors.emergencyRed,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  category.emergencyPrompt,
                  style: theme.textTheme.bodyLarge,
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.emergencyRed,
                      foregroundColor: AppColors.white,
                    ),
                    onPressed: () => EmergencyService.confirmAndCall(context),
                    icon: const Icon(Icons.call_rounded),
                    label: const Text(
                      'Call 112 Emergency Helpline',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              ],
            ),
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

class _BulletSectionCard extends StatelessWidget {
  const _BulletSectionCard({
    required this.title,
    required this.icon,
    required this.accentColor,
    required this.items,
    this.highlightTint,
  });

  final String title;
  final IconData icon;
  final Color accentColor;
  final List<String> items;
  final Color? highlightTint;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      color: highlightTint,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: accentColor, size: 22),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ...items.map((item) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: accentColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        item,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontSize: 14.5,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
