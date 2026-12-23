import 'package:material_ui/material_ui.dart';
import '../../core/state/settings_controller.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/first_aid_models.dart';
import '../../data/repositories/first_aid_repository.dart';
import '../widgets/injury_category_card.dart';
import 'first_aid_instruction_screen.dart';
import 'search_screen.dart';
import 'warnings_safety_screen.dart';

/// Catalog screen displaying all 8 injury categories with urgency filters.
class FirstAidCatalogScreen extends StatefulWidget {
  const FirstAidCatalogScreen({
    super.key,
    required this.settingsController,
  });

  final SettingsController settingsController;

  @override
  State<FirstAidCatalogScreen> createState() => _FirstAidCatalogScreenState();
}

class _FirstAidCatalogScreenState extends State<FirstAidCatalogScreen> {
  UrgencyLevel? _selectedUrgency;

  void _openCategory(InjuryCategory category) {
    widget.settingsController.recordViewedGuide(category.id);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => FirstAidInstructionScreen(
          category: category,
          settingsController: widget.settingsController,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final filteredCategories = _selectedUrgency == null
        ? FirstAidRepository.categories
        : FirstAidRepository.categories
            .where((c) => c.urgencyLevel == _selectedUrgency)
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('First Aid Guides'),
        actions: [
          IconButton(
            tooltip: 'Search First Aid',
            icon: const Icon(Icons.search_rounded),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => SearchScreen(
                    settingsController: widget.settingsController,
                  ),
                ),
              );
            },
          ),
          IconButton(
            tooltip: 'Warnings & Safety',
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
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
            child: Row(
              children: [
                ChoiceChip(
                  label: Text('All (${FirstAidRepository.categories.length})'),
                  selected: _selectedUrgency == null,
                  onSelected: (_) => setState(() => _selectedUrgency = null),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Life-Threatening'),
                  selected: _selectedUrgency == UrgencyLevel.critical,
                  onSelected: (_) => setState(
                    () => _selectedUrgency = UrgencyLevel.critical,
                  ),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Urgent Care'),
                  selected: _selectedUrgency == UrgencyLevel.urgent,
                  onSelected: (_) => setState(
                    () => _selectedUrgency = UrgencyLevel.urgent,
                  ),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Basic First Aid'),
                  selected: _selectedUrgency == UrgencyLevel.basic,
                  onSelected: (_) => setState(
                    () => _selectedUrgency = UrgencyLevel.basic,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
              itemCount: filteredCategories.length + 1,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                if (index == filteredCategories.length) {
                  return Card(
                    color: isDark ? AppColors.darkCard : AppColors.softAmberTint,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                      side: BorderSide(
                        color: AppColors.warningAmber.withValues(alpha: 0.45),
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const WarningsSafetyScreen(),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.shield_outlined,
                              color: AppColors.warningAmberDark,
                              size: 28,
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Warning & Safety Reference',
                                    style: theme.textTheme.titleMedium,
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    'Review common first-aid mistakes, unsafe actions, and red-flag symptoms.',
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(Icons.chevron_right_rounded),
                          ],
                        ),
                      ),
                    ),
                  );
                }

                final category = filteredCategories[index];
                return InjuryCategoryCard(
                  category: category,
                  onTap: () => _openCategory(category),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
