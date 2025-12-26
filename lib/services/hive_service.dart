import 'package:hive_flutter/hive_flutter.dart';
import 'package:my_flutter_app/domain/models/post_model.dart';

class HiveService {
  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(PostModelAdapter());
  }
}

