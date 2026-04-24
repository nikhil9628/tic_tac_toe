import 'package:tic_tac_toe/core/constants/enum.dart';

class GobbletPiece {
  final Player player;
  final int size; // 1: Small, 2: Medium, 3: Large
  GobbletPiece(this.player, this.size);
}