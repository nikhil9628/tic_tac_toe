import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tic_tac_toe/core/constants/enum.dart';
import 'package:tic_tac_toe/core/models/game_sate.dart';

class TicTacToeWidget extends StatelessWidget {
  final GameState gameState;
  final Player player;
  final Function(int) onSquareClicked;

  const TicTacToeWidget({
    super.key,
    required this.gameState,
    required this.onSquareClicked,
    required this.player,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() => Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 8.0,
          mainAxisSpacing: 8.0,
        ),
        itemCount: gameState.fields.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return buildGridTile(index);
        },
      ),
    ));
  }

  Widget buildGridTile(int index) {
    return GestureDetector(
      onTap: () {
        if (gameState.status == GameStatus.p1Turn || gameState.status == GameStatus.p2Turn) {
          onSquareClicked(index);
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: gameState.isDarkMode.value ? Colors.white24 : Colors.black26, 
            width: 2
          ),
        ),
        child: Center(
          child: Text(
            getPlayerSymbol(gameState.fields[index]),
            style: TextStyle(
              fontSize: 40, 
              color: gameState.isDarkMode.value ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  String getPlayerSymbol(Player? player) {
    if (player == Player.p1) return gameState.p1Symbol.value;
    if (player == Player.p2) return gameState.p2Symbol.value;
    return '';
  }
}