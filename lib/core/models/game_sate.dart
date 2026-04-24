import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tic_tac_toe/core/constants/enum.dart';

class GameState extends GetxController {
  RxList<Player?> fields = RxList(List.generate(9, (_) => null));
  RxInt p1Wins = 0.obs;
  RxInt p2Wins = 0.obs;
  RxInt draws = 0.obs;

  RxString p1Symbol = "X".obs;
  RxString p2Symbol = "O".obs;
  RxBool isDarkMode = true.obs;

  final RxString eventTrigger = "".obs;

  void claimField(int field) {
    if (field < 0 || field > 8 || fields[field] != null) return;
    if (status != GameStatus.p1Turn && status != GameStatus.p2Turn) return;

    fields[field] = (status == GameStatus.p1Turn) ? Player.p1 : Player.p2;
    _triggerEvent("click");
    _checkGameEnd();
  }

  void _checkGameEnd() {
    if (_hasThreeInARow(Player.p1)) {
      p1Wins.value++;
      _triggerEvent("win");
    } else if (_hasThreeInARow(Player.p2)) {
      p2Wins.value++;
      _triggerEvent("win");
    } else if (fields.where((f) => f != null).length == 9) {
      draws.value++;
      _triggerEvent("draw");
    }
  }

  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    Get.changeThemeMode(isDarkMode.value ? ThemeMode.dark : ThemeMode.light);
  }

  void updateEmojiTheme(String p1, String p2) {
    p1Symbol.value = p1;
    p2Symbol.value = p2;
    resetBoard();
  }

  void _triggerEvent(String type) {
    eventTrigger.value = "${type}_${DateTime.now().millisecondsSinceEpoch}";
  }

  void resetBoard() {
    fields.assignAll(List.generate(9, (_) => null));
  }

  GameStatus get status {
    if (_hasThreeInARow(Player.p1)) return GameStatus.p1Win;
    if (_hasThreeInARow(Player.p2)) return GameStatus.p2Win;
    final occupied = fields.where((f) => f != null).length;
    if (occupied == 9) return GameStatus.draw;
    return (occupied % 2 == 0) ? GameStatus.p1Turn : GameStatus.p2Turn;
  }

  String formattedStatus(Player player) {
    if (status == GameStatus.draw) return 'DRAW';
    bool isP1 = player == Player.p1;
    if ((isP1 && status == GameStatus.p1Win) || (!isP1 && status == GameStatus.p2Win)) return 'YOU WON';
    if ((isP1 && status == GameStatus.p2Win) || (!isP1 && status == GameStatus.p1Win)) return 'THEY WON';
    return (isP1 && status == GameStatus.p1Turn) || (!isP1 && status == GameStatus.p2Turn) ? 'YOUR TURN' : 'THEIR TURN';
  }

  Color formattedStatusColor(Player player) {
    if (status == GameStatus.draw) return Colors.white;
    bool isP1 = player == Player.p1;
    if ((isP1 && status == GameStatus.p1Win) || (!isP1 && status == GameStatus.p2Win)) return Colors.greenAccent;
    if ((isP1 && status == GameStatus.p2Win) || (!isP1 && status == GameStatus.p1Win)) return Colors.redAccent;
    return isDarkMode.value ? Colors.white60 : Colors.black54;
  }

  bool _hasThreeInARow(Player player) {
    final patterns = [[0,1,2],[3,4,5],[6,7,8],[0,3,6],[1,4,7],[2,5,8],[0,4,8],[2,4,6]];
    return patterns.any((p) => fields[p[0]] == player && fields[p[1]] == player && fields[p[2]] == player);
  }
}