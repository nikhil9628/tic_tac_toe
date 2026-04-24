import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:confetti/confetti.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:tic_tac_toe/core/constants/enum.dart';
import 'package:tic_tac_toe/core/models/game_sate.dart';
import 'package:tic_tac_toe/core/widgets/background_wedgets.dart';
import 'package:tic_tac_toe/views/tic_toc_toe/widget/tic_toc_toe_widget.dart';

class TicTacToeScreen extends StatefulWidget {
  const TicTacToeScreen({super.key});

  @override
  State<TicTacToeScreen> createState() => _TicTacToeScreenState();
}

class _TicTacToeScreenState extends State<TicTacToeScreen> {
  // Use Get.find because it was already put in memory in main.dart
  final GameState gameState = Get.find<GameState>();
  final AudioPlayer _audioPlayer = AudioPlayer();
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 2),
    );
    ever(gameState.eventTrigger, (String trigger) {
      if (trigger.startsWith("click"))
        _audioPlayer.play(AssetSource('sounds/click.mp3'));
      if (trigger.startsWith("win")) {
        _audioPlayer.play(AssetSource('sounds/win.mp3'));
        _confettiController.play();
      }
      if (trigger.startsWith("draw"))
        _audioPlayer.play(AssetSource('sounds/draw.mp3'));
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BackgroundWidgets(
      child: SafeArea(
        child: Obx(() {
          final currentPlayer =
              (gameState.fields.where((f) => f != null).length % 2 == 0)
              ? Player.p1
              : Player.p2;
          bool isFinished =
              gameState.status == GameStatus.p1Win ||
              gameState.status == GameStatus.p2Win ||
              gameState.status == GameStatus.draw;

          return Stack(
            alignment: Alignment.topCenter,
            children: [
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        onPressed: () => gameState.toggleTheme(),
                        icon: Icon(
                          gameState.isDarkMode.value
                              ? Icons.light_mode
                              : Icons.dark_mode,
                        ),
                      ),
                    ],
                  ),
                  _buildScoreboard(),
                  _buildEmojiPicker(),
                  Expanded(
                    child: Center(
                      child: Text(
                        gameState.formattedStatus(currentPlayer),
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              color: gameState.formattedStatusColor(
                                currentPlayer,
                              ),
                            ),
                      ),
                    ),
                  ),
                  TicTacToeWidget(
                    gameState: gameState,
                    player: currentPlayer,
                    onSquareClicked: (i) => gameState.claimField(i),
                  ),
                  const Spacer(),
                  _buildResetButton(),
                ],
              ),
              ConfettiWidget(
                confettiController: _confettiController,
                blastDirectionality: BlastDirectionality.explosive,
              ),
              if (isFinished) _buildWinnerBanner(),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildScoreboard() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _scoreItem(
            "P1 (${gameState.p1Symbol.value})",
            gameState.p1Wins.value,
            Colors.blueAccent,
          ),
          _scoreItem("DRAWS", gameState.draws.value, Colors.white70),
          _scoreItem(
            "P2 (${gameState.p2Symbol.value})",
            gameState.p2Wins.value,
            Colors.redAccent,
          ),
        ],
      ),
    );
  }

  Widget _scoreItem(String label, int val, Color col) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(color: col, fontWeight: FontWeight.bold),
        ),
        Text("$val", style: const TextStyle(color: Colors.white, fontSize: 24)),
      ],
    );
  }

  Widget _buildEmojiPicker() {
    final themes = [
      {'p1': 'X', 'p2': 'O'},
      {'p1': '❌', 'p2': '⭕'},
      {'p1': '🍕', 'p2': '🍔'},
      {'p1': '🐱', 'p2': '🐶'},
      {'p1': '👻', 'p2': '🎃'},
      {'p1': '🧟‍♀️', 'p2': '🧟‍♂️'},
    ];
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: themes.length,
        itemBuilder: (ctx, i) => GestureDetector(
          onTap: () =>
              gameState.updateEmojiTheme(themes[i]['p1']!, themes[i]['p2']!),
          child: Container(
            margin: const EdgeInsets.only(left: 10),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white10,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Text(
                "${themes[i]['p1']} vs ${themes[i]['p2']}",
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResetButton() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: ElevatedButton.icon(
        onPressed: () {
          _confettiController.stop();
          gameState.resetBoard();
        },
        icon: const Icon(Icons.refresh),
        label: const Text("RESET BOARD"),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white24,
          foregroundColor: Colors.white,
        ),
      ),
    );
  }

  Widget _buildWinnerBanner() {
    bool isDraw = gameState.status == GameStatus.draw;
    Color color = isDraw ? Colors.grey : Colors.greenAccent;
    return Center(
      child: Container(
        padding: const EdgeInsets.all(32),
        margin: const EdgeInsets.symmetric(horizontal: 40),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.9),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color, width: 4),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isDraw ? "DRAW!" : "WINNER!",
              style: TextStyle(
                fontSize: 30,
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                _confettiController.stop();
                gameState.resetBoard();
              },
              style: ElevatedButton.styleFrom(backgroundColor: color),
              child: const Text(
                "PLAY AGAIN",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
