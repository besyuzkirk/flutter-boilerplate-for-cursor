import 'package:hive_flutter/hive_flutter.dart';
import '../constants/app_constants.dart';

class HiveService {
  static Future<void> initialize() async {
    await Hive.initFlutter();
    // Register adapters here when you create models
    // await Hive.registerAdapter(YourModelAdapter());
  }

  static Future<void> openBoxes() async {
    await Hive.openBox(AppConstants.hiveBoxSettings);
    await Hive.openBox(AppConstants.hiveBoxUser);
  }

  static Box getSettingsBox() {
    return Hive.box(AppConstants.hiveBoxSettings);
  }

  static Box getUserBox() {
    return Hive.box(AppConstants.hiveBoxUser);
  }
}

