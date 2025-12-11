import 'package:hive_flutter/hive_flutter.dart';

import '../../data/models/preferences.dart';

class HiveInit{
  static Future<void> init() async{
    await Hive.initFlutter();

    Hive.registerAdapter(PreferencesAdapter());
    await Hive.openBox<Preferences>('preferencesBox');

  }
}
