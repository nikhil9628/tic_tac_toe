import 'package:hive_flutter/hive_flutter.dart';
import 'local_db_routes.dart';

class LocalDB {
  static String? player1Name;
  static String? player2Name;

  static Future<void> initialize() async {
    await Hive.initFlutter();
    // This waits for ALL routes to open before moving forward
    await Future.wait(LocalDBRoutes.routes.map((e) => Hive.openBox(e)));
  }

  static Future<void> setPlayerNames(String p1, String p2) async {
    player1Name = p1;
    player2Name = p2;
    // Persist to Hive so it survives app restarts
    var box = Hive.box(LocalDBRoutes.userRoute);
    await box.put('p1_name', p1);
    await box.put('p2_name', p2);
  }

  // Check if names exist in the box
  static bool get hasNames {
    var box = Hive.box(LocalDBRoutes.userRoute);
    return box.containsKey('p1_name') && box.containsKey('p2_name');
  }
}