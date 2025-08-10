import 'package:flutter/material.dart';
import '../auth_service.dart';
import 'login_page.dart';

class TicTacToePage extends StatefulWidget {
  const TicTacToePage({super.key});

  @override
  State<TicTacToePage> createState() => _TicTacToePageState();
}

class _TicTacToePageState extends State<TicTacToePage> {
  List<String> _board = List.filled(9, ''); // '', 'X', 'O'
  String _turn = 'X';
  bool _gameOver = false;
  String? _winner; // 'X' | 'O' | 'draw'

  void _reset() {
    setState(() {
      _board = List.filled(9, '');
      _turn = 'X';
      _gameOver = false;
      _winner = null;
    });
  }

  void _tap(int i) {
    if (_gameOver || _board[i].isNotEmpty) return;
    setState(() {
      _board[i] = _turn;
      _turn = _turn == 'X' ? 'O' : 'X';
    });
    _checkResult();
  }

  void _checkResult() {
    final lines = const [
      [0,1,2],[3,4,5],[6,7,8], // rows
      [0,3,6],[1,4,7],[2,5,8], // cols
      [0,4,8],[2,4,6],         // diagonals
    ];
    for (final l in lines) {
      final a = _board[l[0]], b = _board[l[1]], c = _board[l[2]];
      if (a.isNotEmpty && a == b && b == c) {
        _finish(a); return;
      }
    }
    if (!_board.contains('')) _finish('draw');
  }

  void _finish(String result) {
    setState(() {
      _gameOver = true;
      _winner = result;
    });
    _showResultDialog();
  }

  Future<void> _showResultDialog() async {
    final title = _winner == 'draw' ? 'Égalité' : 'Victoire';
    final msg   = _winner == 'draw' ? 'Match nul.' : 'Le gagnant: ${_winner!}';
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(msg),
        actions: [
          TextButton(
            onPressed: () { Navigator.pop(context); _reset(); },
            child: const Text('Rejouer'),
          ),
        ],
      ),
    );
  }

  Future<void> _logout() async {
    await AuthService.logout();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tic Tac Toe'),
        actions: [
          IconButton(onPressed: _reset, icon: const Icon(Icons.refresh)),
          IconButton(onPressed: _logout, icon: const Icon(Icons.logout)),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),
          Text('Tour: $_turn', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, crossAxisSpacing: 8, mainAxisSpacing: 8),
              itemCount: 9,
              itemBuilder: (context, i) {
                final v = _board[i];
                return GestureDetector(
                  onTap: () => _tap(i),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Theme.of(context).colorScheme.surfaceVariant,
                    ),
                    child: Center(
                      child: Text(
                        v,
                        style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
