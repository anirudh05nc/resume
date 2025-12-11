import 'package:hive/hive.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/preferences.dart';

part 'preferences_repo.g.dart';

@riverpod
class PreferencesRepository extends _$PreferencesRepository {
  final _box = Hive.box<Preferences>('preferencesBox');
  static const String _preferencesKey = 'user_preferences';

  Preferences build() {
    return _box.get(_preferencesKey) ?? Preferences(14, 0xFF000000, 0xFFFFFFFF);
  }

  Preferences getPreferences(){
    final p =  _box.get(_preferencesKey) ?? Preferences(14, 0xFF000000, 0xFFFFFFFF);
    return Preferences(p.fontSize, p.fontColor, p.bgColor);
  }

  Future<void> changeFontSize(int value) async{
    final prefs = getPreferences();
    prefs.fontSize = value;
    await _box.put(_preferencesKey, prefs);
  }

  Future<void> changeFontColor(int value) async{
    final prefs = getPreferences();
    prefs.fontColor = value;
    await _box.put(_preferencesKey, prefs);
  }

  Future<void> changeBGColor(int value) async{
    final prefs = getPreferences();
    prefs.bgColor = value;
    await _box.put(_preferencesKey, prefs);
  }
}