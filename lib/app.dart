import 'package:material_ui/material_ui.dart';
import 'core/state/settings_controller.dart';
import 'core/theme/app_theme.dart';
import 'presentation/screens/splash_screen.dart';

/// Root MaterialApp configured with dynamic dark mode and adjustable text scaling.
class FirstSparkApp extends StatelessWidget {
  const FirstSparkApp({
    super.key,
    required this.settingsController,
    this.homeOverride,
  });

  final SettingsController settingsController;
  final Widget? homeOverride;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: settingsController,
      builder: (context, _) {
        return MaterialApp(
          title: 'FirstSpark',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode:
              settingsController.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          builder: (context, child) {
            final mediaQuery = MediaQuery.of(context);
            return MediaQuery(
              data: mediaQuery.copyWith(
                textScaler: TextScaler.linear(settingsController.textScale),
              ),
              child: child ?? const SizedBox.shrink(),
            );
          },
          home: homeOverride ??
              SplashScreen(settingsController: settingsController),
        );
      },
    );
  }
}
