import 'package:firstspark/app.dart';
import 'package:firstspark/core/state/settings_controller.dart';
import 'package:firstspark/data/repositories/first_aid_repository.dart';
import 'package:firstspark/presentation/screens/main_shell.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('Repository includes all 8 required injury categories and search works',
      () {
    final titles = FirstAidRepository.categories.map((c) => c.title).toList();
    expect(
      titles,
      containsAll([
        'Cuts and Wounds',
        'Burns and Scalds',
        'Nosebleeds',
        'Sprains',
        'Falls and Minor Injuries',
        'Choking',
        'Allergic Reactions',
        'Fractures',
      ]),
    );
    expect(FirstAidRepository.categories.length, 8);

    for (final category in FirstAidRepository.categories) {
      expect(category.description.isNotEmpty, isTrue);
      expect(category.warningSigns.isNotEmpty, isTrue);
      expect(category.immediateActions.isNotEmpty, isTrue);
      expect(category.steps.length, greaterThanOrEqualTo(4));
      expect(category.safetyPrecautions.isNotEmpty, isTrue);
      expect(category.thingsToAvoid.isNotEmpty, isTrue);
      expect(category.seekMedicalAttention.isNotEmpty, isTrue);
      expect(category.emergencyPrompt.contains('112'), isTrue);
    }

    final burnResults = FirstAidRepository.searchCategories('burn');
    expect(burnResults.any((c) => c.id == 'burns_scalds'), isTrue);

    final heimlichResults = FirstAidRepository.searchCategories('heimlich');
    expect(heimlichResults.any((c) => c.id == 'choking'), isTrue);
  });

  testWidgets('Splash screen navigates to Onboarding on first launch',
      (tester) async {
    final controller = await SettingsController.load();
    await tester.pumpWidget(FirstSparkApp(settingsController: controller));

    expect(find.text('FirstSpark'), findsOneWidget);
    expect(
      find.text('A Small Spark of Knowledge,\nA Big Step Towards Safety.'),
      findsOneWidget,
    );

    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();

    expect(find.text('Calm Guidance When Seconds Matter'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
  });

  testWidgets('Bottom navigation, search, instruction steps, 112 dialog, and settings work',
      (tester) async {
    SharedPreferences.setMockInitialValues({
      'firstspark_onboarding_complete': true,
    });
    final controller = await SettingsController.load();

    Future<void> pumpTransition() async {
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pump(const Duration(milliseconds: 600));
    }

    await tester.pumpWidget(
      FirstSparkApp(
        settingsController: controller,
        homeOverride: MainShell(settingsController: controller),
      ),
    );
    await pumpTransition();

    // Home Dashboard renders
    expect(find.text('Popular First-Aid Guides'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Injury Categories'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Injury Categories'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Warnings & Common Mistakes'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Warnings & Common Mistakes'));
    await pumpTransition();
    expect(find.text('Warnings & Safety'), findsOneWidget);
    await tester.pageBack();
    await pumpTransition();

    // Navigate to First Aid tab
    await tester.tap(find.text('First Aid'));
    await pumpTransition();
    expect(find.text('First Aid Guides'), findsOneWidget);

    // Open Burns and Scalds instruction screen
    await tester.tap(find.text('Burns and Scalds'));
    await pumpTransition();

    expect(find.text('Step 1 of 5'), findsOneWidget);
    expect(find.text('Stop the Burning Process'), findsOneWidget);

    // Test Next Step & Previous Step navigation
    await tester.ensureVisible(find.text('Next Step'));
    await tester.pump();
    await tester.tap(find.text('Next Step'));
    await pumpTransition();
    expect(find.text('Step 2 of 5'), findsOneWidget);
    expect(find.text('Cool Under Running Water (20 Minutes)'), findsOneWidget);

    await tester.ensureVisible(find.text('Previous'));
    await tester.pump();
    await tester.tap(find.text('Previous'));
    await pumpTransition();
    expect(find.text('Step 1 of 5'), findsOneWidget);

    // Navigate back to First Aid tab and open Search
    await tester.pageBack();
    await pumpTransition();

    await tester.tap(find.byTooltip('Search First Aid'));
    await pumpTransition();
    await tester.enterText(find.byType(TextField), 'choking');
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('Matching Injury Guides (1)'), findsOneWidget);
    expect(find.text('Choking'), findsWidgets);

    await tester.pageBack();
    await pumpTransition();

    // Navigate to Emergency tab and test confirmation dialog before calling 112
    await tester.tap(find.text('Emergency'));
    await pumpTransition();
    expect(find.text('Emergency Assistance'), findsOneWidget);
    expect(find.text('112'), findsOneWidget);

    await tester.tap(find.text('TAP TO CALL'));
    await pumpTransition();
    expect(find.text('Call 112?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await pumpTransition();

    // Navigate to Settings tab and toggle Dark Mode + inspect About & Privacy
    await tester.tap(find.text('Settings'));
    await pumpTransition();
    expect(controller.isDarkMode, isFalse);

    await tester.tap(find.text('Dark Mode'));
    await pumpTransition();
    expect(controller.isDarkMode, isTrue);

    await tester.scrollUntilVisible(
      find.text('About FirstSpark'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('About FirstSpark'));
    await pumpTransition();
    expect(find.text('About FirstSpark'), findsWidgets);
    await tester.tap(find.text('Close'));
    await pumpTransition();

    await tester.tap(find.text('Privacy Information'));
    await pumpTransition();
    expect(find.text('Got It'), findsOneWidget);
    await tester.tap(find.text('Got It'));
    await pumpTransition();

    // Return to Home tab and verify Recently Viewed appears for Burns and Scalds
    await tester.tap(find.text('Home'));
    await pumpTransition();
    await tester.scrollUntilVisible(
      find.text('Recently Viewed'),
      -200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Recently Viewed'), findsOneWidget);
  });
}
