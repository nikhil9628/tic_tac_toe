import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tic_tac_toe/core/local_db/local_db.dart';
import 'package:tic_tac_toe/core/models/game_sate.dart';
import 'package:tic_tac_toe/views/splash_screen/splash_screen.dart';

void main() async {
  // Required for calling native code (Hive/PathProvider) before runApp
  WidgetsFlutterBinding.ensureInitialized();

  // Wait for Hive to open all boxes defined in LocalDBRoutes
  await LocalDB.initialize();

  // Inject the GameState into memory
  Get.put(GameState());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tic Tac Toe',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: const SplaceScreen(),
    );
  }
}