import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tic_tac_toe/core/assets/assets.dart';
import 'package:tic_tac_toe/core/local_db/local_db.dart';
import 'package:tic_tac_toe/core/models/game_sate.dart';
import 'package:tic_tac_toe/core/widgets/background_wedgets.dart';
import 'package:tic_tac_toe/core/widgets/custom_button.dart';
import 'package:tic_tac_toe/core/widgets/custom_chip.dart';
import 'package:tic_tac_toe/views/localtictoctoe.dart';
// import 'package:tic_tac_toe/views/tic_toc_toe/localtictoctoe.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure GameState is active
    Get.find<GameState>();

    return BackgroundWidgets(
      child: SafeArea(
        child: Column(
          children: [
            // Displaying both player names in the header
            CustomChip(
              title: '${LocalDB.player1Name ?? 'P1'} vs ${LocalDB.player2Name ?? 'P2'}'
            ),
            
            Expanded(
              flex: 4,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.only(right: 32),
                  child: Image.asset(Assets.images.banner),
                ),
              ),
            ),
            
            Expanded(
              flex: 2,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomButton(
                      title: 'START BATTLE',
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const TicTacToeScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      "Local Pass & Play Mode",
                      style: TextStyle(color: Colors.white54, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}