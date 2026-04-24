import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tic_tac_toe/core/constants/colors.dart';
import 'package:tic_tac_toe/core/models/game_sate.dart';

class BackgroundWidgets extends StatelessWidget {
  final Widget child;
  const BackgroundWidgets({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        final GameState gameState = Get.find<GameState>();
        return Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: gameState.isDarkMode.value 
                ? CustomColors.bgGradient 
                : const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFFE0F7FA), Color(0xFFFFFFFF)],
                  ),
          ),
          child: child,
        );
      }),
    );
  }
}