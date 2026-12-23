import 'package:material_ui/material_ui.dart';
import '../../core/state/settings_controller.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/first_aid_models.dart';
import '../../data/repositories/first_aid_repository.dart';
import '../widgets/injury_category_card.dart';
import 'first_aid_instruction_screen.dart';
import 'warnings_safety_screen.dart';

/// Instant offline search across all injury guides, symptoms, steps, and safety warnings.
class SearchScreen extends StatefulWidget {
  const SearchScreen({
    super.key,
    required this.settingsController,
  });

  final SettingsController settingsController;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  static const List<String> _quickTags = [
    'Burn',
    'Choking',
    'Bleeding',
    'Allergy',
    'Fracture',
    'Nosebleed',
    'Sprain',
    'Fall',
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _setQuery(String value) {
    setState(() {
      _query = value;
      if (_controller.text != value) {
        _controller.text = value;
        _controller.selection = TextSelection.fromPosition(
          TextPosition(offset: value.length),
        );
      }
    });
  }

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
    final categoryResults = FirstAidRepository.searchCategories(_query);
    final warningResults = _query.trim().isEmpty
        ? const <SafetyWarningItem>[]
        : FirstAidRepository.searchWarnings(_query);

    final hasNoMatches = categoryResults.isEmpty && warningResults.isEmpty;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search First Aid'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
            child: TextField(
              controller: _controller,
              autofocus: true,
              textInputAction: TextInputAction.search,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Type injury, symptom, or keyword...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        tooltip: 'Clear search',
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () => _setQuery(''),
                      )
                    : null,
              ),
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _quickTags.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final tag = _quickTags[index];
                final selected =
                    _query.trim().toLowerCase() == tag.toLowerCase();
                return ActionChip(
                  label: Text(tag),
                  backgroundColor: selected
                      ? theme.colorScheme.primaryContainer
                      : null,
                  onPressed: () => _setQuery(selected ? '' : tag),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: hasNoMatches
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(28),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.search_off_rounded,
                            size: 54,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'No matching guides found',
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Try keywords like "burn", "choking", "bleeding", "sprain", or "allergy".',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 16),
                          OutlinedButton(
                            onPressed: () => _setQuery(''),
                            child: const Text('Show All Guides'),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                    children: [
                      if (categoryResults.isNotEmpty) ...[
                        Text(
                          _query.trim().isEmpty
                              ? 'All Injury Categories (${categoryResults.length})'
                              : 'Matching Injury Guides (${categoryResults.length})',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 10),
                        ...categoryResults.map(
                          (category) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: InjuryCategoryCard(
                              category: category,
                              onTap: () => _openCategory(category),
                            ),
                          ),
                        ),
                      ],
                      if (warningResults.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(
                          'Related Safety Warnings (${warningResults.length})',
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: 10),
                        ...warningResults.map(
                          (warning) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Card(
                              child: ListTile(
                                leading: const Icon(
                                  Icons.warning_amber_rounded,
                                  color: AppColors.warningAmberDark,
                                ),
                                title: Text(
                                  warning.title,
                                  style: theme.textTheme.titleMedium,
                                ),
                                subtitle: Text(
                                  warning.safeAlternative,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                trailing:
                                    const Icon(Icons.chevron_right_rounded),
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute<void>(
                                      builder: (_) =>
                                          const WarningsSafetyScreen(),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
