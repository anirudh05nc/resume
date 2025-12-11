import 'package:resume/data/models/preferences.dart';
import 'package:resume/data/repositories/preferences_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'preferences_provider.g.dart';

@riverpod
class PreferencesController extends _$PreferencesController{

  @override
  Preferences build(){
    final repo = ref.watch(preferencesRepositoryProvider.notifier);
    return repo.getPreferences();
  }

  Future<void> changeFontSize(int value) async {
    final repo = ref.read(preferencesRepositoryProvider.notifier);
    await repo.changeFontSize(value);
    state = repo.getPreferences();
  }

  Future<void> changeFontColor(int value) async {
    final repo = ref.read(preferencesRepositoryProvider.notifier);
    await repo.changeFontColor(value);
    state = repo.getPreferences();
  }

  Future<void> changeBGColor(int value) async {
    final repo = ref.read(preferencesRepositoryProvider.notifier);
    await repo.changeBGColor(value);
    state = repo.getPreferences();
  }
}