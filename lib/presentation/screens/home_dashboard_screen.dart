import 'package:material_ui/material_ui.dart';
import '../../core/state/settings_controller.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/first_aid_models.dart';
import '../../data/repositories/first_aid_repository.dart';
import '../widgets/emergency_banner_card.dart';
import '../widgets/first_spark_logo.dart';
import '../widgets/injury_category_card.dart';
import 'first_aid_instruction_screen.dart';
import 'search_screen.dart';
import 'warnings_safety_screen.dart';

/// Main Home Dashboard with emergency prompt, search, categories, and safety reminders.
class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({
    super.key,
    required this.settingsController,
    required this.onSelectTab,
  });

  final SettingsController settingsController;
  final ValueChanged<int> onSelectTab;

  void _openGuide(BuildContext context, InjuryCategory category) {
    settingsController.recordViewedGuide(category.id);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => FirstAidInstructionScreen(
          category: category,
          settingsController: settingsController,
        ),
      ),
    );
  }

  void _openSearch(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SearchScreen(settingsController: settingsController),
      ),
    );
  }

  void _openWarnings(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const WarningsSafetyScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final allCategories = FirstAidRepository.categories;
    final popularGuides = FirstAidRepository.popularGuides;

    return AnimatedBuilder(
      animation: settingsController,
      builder: (context, _) {
        final recentGuides = settingsController.recentGuideIds
            .map(FirstAidRepository.findById)
            .whereType<InjuryCategory>()
            .toList();

        return SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // Welcome Header
                    Row(
                      children: [
                        const FirstSparkLogo(size: 48, lightBackground: true),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'FirstSpark',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                'Stay calm. Clear guidance is ready offline.',
                                style: theme.textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.darkCard
                                : AppColors.softGreenTint,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color:
                                  AppColors.successGreen.withValues(alpha: 0.35),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.offline_pin_rounded,
                                size: 15,
                                color: AppColors.successGreen,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Offline',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: isDark
                                      ? AppColors.darkTextPrimary
                                      : AppColors.successGreen,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),

                    // Working Search Bar Trigger
                    Material(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(16),
                      child: InkWell(
                        onTap: () => _openSearch(context),
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border:
                                Border.all(color: theme.colorScheme.outline),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.search_rounded,
                                color: theme.colorScheme.secondary,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'Search burns, choking, cuts, fractures...',
                                  style: theme.textTheme.bodyMedium,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Icon(
                                Icons.tune_rounded,
                                size: 18,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),

                    // Emergency Assistance Card
                    EmergencyBannerCard(
                      onOpenEmergencyTab: () => onSelectTab(2),
                    ),

                    if (recentGuides.isNotEmpty) ...[
                      const SizedBox(height: 22),
                      Text(
                        'Recently Viewed',
                        style: theme.textTheme.titleLarge,
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: recentGuides.map((guide) {
                          return ActionChip(
                            avatar: Icon(
                              guide.icon,
                              size: 18,
                              color: guide.accentColor,
                            ),
                            label: Text(guide.title),
                            onPressed: () => _openGuide(context, guide),
                          );
                        }).toList(),
                      ),
                    ],
                    const SizedBox(height: 24),

                    // Popular First-Aid Guides
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Popular First-Aid Guides',
                          style: theme.textTheme.titleLarge,
                        ),
                        TextButton(
                          onPressed: () => onSelectTab(1),
                          child: const Text('See All'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 138,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: popularGuides.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 12),
                        itemBuilder: (context, index) {
                          final guide = popularGuides[index];
                          return SizedBox(
                            width: 220,
                            child: Card(
                              clipBehavior: Clip.antiAlias,
                              child: InkWell(
                                onTap: () => _openGuide(context, guide),
                                borderRadius: BorderRadius.circular(18),
                                child: Padding(
                                  padding: const EdgeInsets.all(14),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.all(8),
                                            decoration: BoxDecoration(
                                              color:
                                                  guide.accentColor.withValues(
                                                alpha: isDark ? 0.24 : 0.12,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Icon(
                                              guide.icon,
                                              color: guide.accentColor,
                                              size: 20,
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Text(
                                              guide.urgencyLevel.label,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 11.5,
                                                fontWeight: FontWeight.w700,
                                                color: guide.accentColor,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const Spacer(),
                                      Text(
                                        guide.title,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: theme.textTheme.titleMedium,
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        guide.subtitle,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style:
                                            theme.textTheme.bodyMedium?.copyWith(
                                          fontSize: 12,
                                          height: 1.3,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Injury Categories (Responsive 2-column rows, safe at any font size)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Injury Categories',
                          style: theme.textTheme.titleLarge,
                        ),
                        Text(
                          '${allCategories.length} guides',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _ResponsiveCategoryGrid(
                      categories: allCategories,
                      onTap: (category) => _openGuide(context, category),
                    ),
                    const SizedBox(height: 24),

                    // Safety Reminders & Warnings Card
                    Text(
                      'Safety Reminders',
                      style: theme.textTheme.titleLarge,
                    ),
                    const SizedBox(height: 10),
                    Card(
                      color:
                          isDark ? AppColors.darkCard : AppColors.softAmberTint,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                        side: BorderSide(
                          color: AppColors.warningAmber.withValues(alpha: 0.45),
                        ),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => _openWarnings(context),
                        borderRadius: BorderRadius.circular(18),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppColors.warningAmber.withValues(
                                    alpha: 0.18,
                                  ),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: const Icon(
                                  Icons.warning_amber_rounded,
                                  color: AppColors.warningAmberDark,
                                  size: 28,
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Warnings & Common Mistakes',
                                      style: theme.textTheme.titleMedium,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Know what NOT to do—like putting butter on burns or tilting the head back for nosebleeds.',
                                      style:
                                          theme.textTheme.bodyMedium?.copyWith(
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 16,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Medical Disclaimer Box
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: theme.colorScheme.outline),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.info_outline_rounded,
                            size: 18,
                            color: theme.colorScheme.secondary,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              FirstAidRepository.medicalDisclaimer,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontSize: 12.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ]),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Builds responsive 2-column rows that expand naturally with text scaling.
class _ResponsiveCategoryGrid extends StatelessWidget {
  const _ResponsiveCategoryGrid({
    required this.categories,
    required this.onTap,
  });

  final List<InjuryCategory> categories;
  final ValueChanged<InjuryCategory> onTap;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (int i = 0; i < categories.length; i += 2) {
      final first = categories[i];
      final second = i + 1 < categories.length ? categories[i + 1] : null;
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: InjuryCategoryCard(
                  category: first,
                  compact: true,
                  onTap: () => onTap(first),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: second != null
                    ? InjuryCategoryCard(
                        category: second,
                        compact: true,
                        onTap: () => onTap(second),
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      );
      if (i + 2 < categories.length) {
        rows.add(const SizedBox(height: 12));
      }
    }
    return Column(children: rows);
  }
}
