import 'package:flutter/material.dart';
import 'package:simple_tic_tac_toe_flutter/contants/colors.dart';

class GameBoard extends StatelessWidget {
  final List<String> board;
  final Function(int) onTap;
  final Color Function(String) getPlayerColor;
  const GameBoard({
    super.key,
    required this.board,
    required this.onTap,
    required this.getPlayerColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: AspectRatio(
        aspectRatio: 1,
        child: GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: 9,
          itemBuilder: (context, index) => GestureDetector(
            onTap: () => onTap(index),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  board[index],
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: getPlayerColor(board[index]),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
