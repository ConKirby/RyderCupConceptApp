import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppSection { map, transport, accessibility, settings }

class AppSettingsController extends ChangeNotifier {
  AppSettingsController({
    this.largeText = false,
    this.highContrast = false,
    this.reduceMotion = false,
    this.showMapDetail = true,
    this.defaultSection = AppSection.map,
    SharedPreferencesAsync? preferences,
  }) : _preferences = preferences;

  static const _largeTextKey = 'largeText';
  static const _highContrastKey = 'highContrast';
  static const _reduceMotionKey = 'reduceMotion';
  static const _showMapDetailKey = 'showMapDetail';
  static const _defaultSectionKey = 'defaultSection';

  final SharedPreferencesAsync? _preferences;

  bool largeText;
  bool highContrast;
  bool reduceMotion;
  bool showMapDetail;
  AppSection defaultSection;

  static Future<AppSettingsController> load() async {
    final preferences = SharedPreferencesAsync();
    final sectionName = await preferences.getString(_defaultSectionKey);

    return AppSettingsController(
      largeText: await preferences.getBool(_largeTextKey) ?? false,
      highContrast: await preferences.getBool(_highContrastKey) ?? false,
      reduceMotion: await preferences.getBool(_reduceMotionKey) ?? false,
      showMapDetail: await preferences.getBool(_showMapDetailKey) ?? true,
      defaultSection: AppSection.values.firstWhere(
        (section) => section.name == sectionName,
        orElse: () => AppSection.map,
      ),
      preferences: preferences,
    );
  }

  Future<void> setLargeText(bool value) async {
    largeText = value;
    notifyListeners();
    await _preferences?.setBool(_largeTextKey, value);
  }

  Future<void> setHighContrast(bool value) async {
    highContrast = value;
    notifyListeners();
    await _preferences?.setBool(_highContrastKey, value);
  }

  Future<void> setReduceMotion(bool value) async {
    reduceMotion = value;
    notifyListeners();
    await _preferences?.setBool(_reduceMotionKey, value);
  }

  Future<void> setShowMapDetail(bool value) async {
    showMapDetail = value;
    notifyListeners();
    await _preferences?.setBool(_showMapDetailKey, value);
  }

  Future<void> setDefaultSection(AppSection value) async {
    defaultSection = value;
    notifyListeners();
    await _preferences?.setString(_defaultSectionKey, value.name);
  }

  Future<void> reset() async {
    largeText = false;
    highContrast = false;
    reduceMotion = false;
    showMapDetail = true;
    defaultSection = AppSection.map;
    notifyListeners();

    await Future.wait([
      _preferences?.remove(_largeTextKey) ?? Future.value(),
      _preferences?.remove(_highContrastKey) ?? Future.value(),
      _preferences?.remove(_reduceMotionKey) ?? Future.value(),
      _preferences?.remove(_showMapDetailKey) ?? Future.value(),
      _preferences?.remove(_defaultSectionKey) ?? Future.value(),
    ]);
  }
}
