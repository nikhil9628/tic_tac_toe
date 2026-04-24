// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:tic_tac_toe/core/local_db/local_db.dart';
import 'package:tic_tac_toe/core/widgets/background_wedgets.dart';
import 'package:tic_tac_toe/core/widgets/custom_button.dart';
import 'package:tic_tac_toe/core/widgets/custom_chip.dart';
import 'package:tic_tac_toe/core/widgets/text_field.dart';
import 'package:tic_tac_toe/views/home_screen.dart';

class UserNameScreen extends StatefulWidget {
  const UserNameScreen({super.key});

  @override
  State<UserNameScreen> createState() => _UserNameScreenState();
}

class _UserNameScreenState extends State<UserNameScreen> {
  // Separate controllers for each player
  final TextEditingController p1Controller = TextEditingController();
  final TextEditingController p2Controller = TextEditingController();

  @override
  void dispose() {
    p1Controller.dispose();
    p2Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return BackgroundWidgets(
      child: SafeArea(
        child: SingleChildScrollView(
          // Added scroll view to prevent keyboard overlap
          child: Column(
            children: [
              const CustomChip(title: 'PLAYER REGISTRATION'),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(top: 70),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Player 1 Input
                    
                    Text(
                      'Player 1 (X)',
                     
                      style: textTheme.bodyLarge?.copyWith(
                        color: const Color.fromARGB(179, 225, 217, 220),
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFieldWidget(controller: p1Controller),

                    const SizedBox(height: 30),

                    // Player 2 Input
                    Text(
                      'Player 2 (O)',
                      style: textTheme.bodyLarge?.copyWith(
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextFieldWidget(controller: p2Controller),
                  ],
                ),
              ),
              const SizedBox(height: 60),
              CustomButton(
                title: 'Continue',
                onTap: () async {
                  // Validate that both names are entered
                  if (p1Controller.text.trim().isNotEmpty &&
                      p2Controller.text.trim().isNotEmpty) {
                    // Update LocalDB to store both names
                    await LocalDB.setPlayerNames(
                      p1Controller.text.trim(),
                      p2Controller.text.trim(),
                    );

                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                    );
                  } else {
                    Get.snackbar(
                      "Missing Names",
                      "Please enter names for both players",
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.redAccent,
                      colorText: Colors.white,
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
