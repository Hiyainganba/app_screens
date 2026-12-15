import 'package:hive_flutter/hive_flutter.dart';

class LocalStorageService {
  static const String appBoxName = 'app_box';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(appBoxName);
  }

  static Box get appBox {
    if (!Hive.isBoxOpen(appBoxName)) {
      throw StateError('Hive box "$appBoxName" is not open yet.');
    }
    return Hive.box(appBoxName);
  }
}