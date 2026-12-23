import 'package:material_ui/material_ui.dart';

/// Priority level for an injury or medical situation.
enum UrgencyLevel {
  basic,
  urgent,
  critical,
}

extension UrgencyLevelX on UrgencyLevel {
  String get label {
    switch (this) {
      case UrgencyLevel.basic:
        return 'Basic First Aid';
      case UrgencyLevel.urgent:
        return 'Urgent Care';
      case UrgencyLevel.critical:
        return 'Life-Threatening Risk';
    }
  }
}

/// Represents a single numbered step in a first-aid procedure.
class FirstAidStep {
  const FirstAidStep({
    required this.stepNumber,
    required this.title,
    required this.instruction,
    required this.tip,
    required this.icon,
  });

  final int stepNumber;
  final String title;
  final String instruction;
  final String tip;
  final IconData icon;
}

/// Complete offline first-aid guide for a specific injury category.
class InjuryCategory {
  const InjuryCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.urgencyLevel,
    required this.isPopular,
    required this.keywords,
    required this.description,
    required this.warningSigns,
    required this.immediateActions,
    required this.steps,
    required this.safetyPrecautions,
    required this.thingsToAvoid,
    required this.seekMedicalAttention,
    required this.emergencyPrompt,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final UrgencyLevel urgencyLevel;
  final bool isPopular;
  final List<String> keywords;
  final String description;
  final List<String> warningSigns;
  final List<String> immediateActions;
  final List<FirstAidStep> steps;
  final List<String> safetyPrecautions;
  final List<String> thingsToAvoid;
  final List<String> seekMedicalAttention;
  final String emergencyPrompt;
}

/// Categorized warning and safety item.
enum SafetyWarningType {
  commonMistake,
  unsafeAction,
  redFlagSign,
}

class SafetyWarningItem {
  const SafetyWarningItem({
    required this.title,
    required this.description,
    required this.safeAlternative,
    required this.type,
    required this.icon,
  });

  final String title;
  final String description;
  final String safeAlternative;
  final SafetyWarningType type;
  final IconData icon;
}

/// Emergency service contact entry.
class EmergencyContactInfo {
  const EmergencyContactInfo({
    required this.number,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.isPrimary,
  });

  final String number;
  final String title;
  final String subtitle;
  final IconData icon;
  final bool isPrimary;
}
