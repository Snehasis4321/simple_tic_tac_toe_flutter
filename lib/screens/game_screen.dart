import 'package:flutter/material.dart';
import 'package:simple_tic_tac_toe_flutter/contants/colors.dart';
import 'package:simple_tic_tac_toe_flutter/widgets/game_board.dart';

class TicTacToeScreen extends StatefulWidget {
  const TicTacToeScreen({super.key});

  @override
  State<TicTacToeScreen> createState() => _TicTacToeScreenState();
}

class _TicTacToeScreenState extends State<TicTacToeScreen> {
  List<String> board = List.filled(9, ''); //['','','','','','','','','',]
  String currentPlayer = 'X';
  bool gameOver = false;

  bool _checkWinner() {
    const winPatterns = [
      [0, 1, 2], [3, 4, 5], [6, 7, 8], // rows
      [0, 3, 6], [1, 4, 7], [2, 5, 8], // columns
      [0, 4, 8], [2, 4, 6], // diagonals
    ];

    for (var pattern in winPatterns) {
      if (board[pattern[0]] != '' &&
          board[pattern[0]] == board[pattern[1]] &&
          board[pattern[1]] == board[pattern[2]]) {
        return true;
      }
    }
    return false;
  }

  void _handleTap(int index) {
    if (board[index] == '' && !gameOver) {
      setState(() {
        board[index] = currentPlayer;
        if (_checkWinner()) {
          gameOver = true;
          _showResultDialog('$currentPlayer wins!');
        } else if (!board.contains('')) {
          gameOver = true;
          _showResultDialog('Match Draw');
        } else {
          currentPlayer = currentPlayer == 'X' ? 'O' : 'X';
        }
      });
    }
  }

  void _showResultDialog(String result) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Game Over'),
        content: Text(result, style: const TextStyle(fontSize: 20)),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              _resetGame();
            },
            child: const Text(
              'New Game',
              style: TextStyle(color: AppColors.playerX),
            ),
          ),
        ],
      ),
    );
  }

  void _resetGame() {
    setState(() {
      board = List.filled(9, '');
      currentPlayer = 'X';
      gameOver = false;
    });
  }

  Color _getPlayerColor(String player) {
    if (player == 'X') return AppColors.playerX;
    if (player == 'O') return AppColors.playerO;
    return Colors.transparent;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "TIC TAC TOE",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              "Current Player: $currentPlayer",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: _getPlayerColor(currentPlayer),
              ),
            ),
          ),
          GameBoard(
            board: board,
            onTap: _handleTap,
            getPlayerColor: _getPlayerColor,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.surface,
        child: Icon(Icons.refresh),
      ),
    );
  }
}
