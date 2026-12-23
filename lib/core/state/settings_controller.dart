import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists and notifies listeners about FirstSpark user preferences.
class SettingsController extends ChangeNotifier {
  SettingsController({
    this._preferences,
    this._isDarkMode = false,
    this._textScale = 1.0,
    this._onboardingComplete = false,
    List<String> recentGuideIds = const [],
  }) : _recentGuideIds = List<String>.from(recentGuideIds);

  static const String _keyDarkMode = 'firstspark_dark_mode';
  static const String _keyTextScale = 'firstspark_text_scale';
  static const String _keyOnboardingComplete = 'firstspark_onboarding_complete';
  static const String _keyRecentGuides = 'firstspark_recent_guides';

  static const double minTextScale = 0.85;
  static const double maxTextScale = 1.40;

  final SharedPreferences? _preferences;
  bool _isDarkMode;
  double _textScale;
  bool _onboardingComplete;
  List<String> _recentGuideIds;

  bool get isDarkMode => _isDarkMode;
  double get textScale => _textScale;
  bool get onboardingComplete => _onboardingComplete;
  List<String> get recentGuideIds => List.unmodifiable(_recentGuideIds);

  /// Loads saved settings from local storage.
  static Future<SettingsController> load() async {
    final prefs = await SharedPreferences.getInstance();
    final isDarkMode = prefs.getBool(_keyDarkMode) ?? false;
    final rawScale = prefs.getDouble(_keyTextScale) ?? 1.0;
    final textScale = rawScale.clamp(minTextScale, maxTextScale);
    final onboardingComplete = prefs.getBool(_keyOnboardingComplete) ?? false;
    final recentGuideIds = prefs.getStringList(_keyRecentGuides) ?? <String>[];

    return SettingsController(
      preferences: prefs,
      isDarkMode: isDarkMode,
      textScale: textScale,
      onboardingComplete: onboardingComplete,
      recentGuideIds: recentGuideIds,
    );
  }

  Future<void> setDarkMode(bool value) async {
    if (_isDarkMode == value) return;
    _isDarkMode = value;
    notifyListeners();
    await _preferences?.setBool(_keyDarkMode, value);
  }

  Future<void> setTextScale(double value) async {
    final clamped = value.clamp(minTextScale, maxTextScale);
    if ((_textScale - clamped).abs() < 0.001) return;
    _textScale = clamped;
    notifyListeners();
    await _preferences?.setDouble(_keyTextScale, clamped);
  }

  Future<void> resetTextScale() => setTextScale(1.0);

  Future<void> setOnboardingComplete(bool value) async {
    if (_onboardingComplete == value) return;
    _onboardingComplete = value;
    notifyListeners();
    await _preferences?.setBool(_keyOnboardingComplete, value);
  }

  Future<void> recordViewedGuide(String guideId) async {
    _recentGuideIds.remove(guideId);
    _recentGuideIds.insert(0, guideId);
    if (_recentGuideIds.length > 4) {
      _recentGuideIds = _recentGuideIds.sublist(0, 4);
    }
    notifyListeners();
    await _preferences?.setStringList(_keyRecentGuides, _recentGuideIds);
  }
}
