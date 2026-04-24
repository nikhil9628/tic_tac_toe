// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:tic_tac_toe/core/assets/assets.dart';
import 'package:tic_tac_toe/core/local_db/local_db.dart';
import 'package:tic_tac_toe/core/widgets/background_wedgets.dart';
import 'package:tic_tac_toe/views/user_name_screen.dart';
import 'package:tic_tac_toe/views/home_screen.dart';

class SplaceScreen extends StatefulWidget {
  const SplaceScreen({super.key});

  @override
  State<SplaceScreen> createState() => _SplaceScreenState();
}

class _SplaceScreenState extends State<SplaceScreen> {
  @override
  void initState() {
    super.initState();

    // Ensures the first frame is drawn before starting the timer
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _navigateToNext();
    });
  }

void _navigateToNext() async {
  await Future.delayed(const Duration(seconds: 3));

  if (!mounted) return;

  // FIX: Check if data exists in the actual Hive box
  bool isNewUser = !LocalDB.hasNames;

  Widget nextScreen = isNewUser ? const UserNameScreen() : const HomeScreen();

  Navigator.of(context).pushReplacement(
    MaterialPageRoute(builder: (context) => nextScreen)
  );
}

  @override
  Widget build(BuildContext context) {
    return BackgroundWidgets(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Displaying the game banner
            Padding(
              padding: const EdgeInsets.only(right: 32),
              child: Image.asset(
                Assets.images.banner,
                width:
                    250, // Added explicit width to help rendering performance
              ),
            ),
            const SizedBox(height: 20),
            // Title text
            const Text(
              'TIC TAC TOE',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
                letterSpacing: 2.0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
