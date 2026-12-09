import 'dart:math';
import 'package:material_ui/material_ui.dart';

class NumberPageGenerator extends StatefulWidget {
  const NumberPageGenerator({super.key});

  @override
  State<NumberPageGenerator> createState() => _NumberPageGeneratorState();
}

class _NumberPageGeneratorState extends State<NumberPageGenerator> {
  static const int _totalRounds = 10;
  final Random _random = Random();

  int _leftNumber = 0;
  int _rightNumber = 0;
  int _round = 0;
  int _correct = 0;
  int _incorrect = 0;

  bool get _isFinished => _round >= _totalRounds;

  @override
  void initState() {
    super.initState();
    _generateNumbers();
  }

  void _generateNumbers() {
    _leftNumber = _random.nextInt(100) + 1;
    do {
      _rightNumber = _random.nextInt(100) + 1;
    } while (_rightNumber == _leftNumber);
  }

  void _onPick(bool pickedLeft) {
    if (_isFinished) return;

    final bool leftIsBigger = _leftNumber > _rightNumber;
    final bool isCorrect = pickedLeft == leftIsBigger;

    setState(() {
      isCorrect ? _correct++ : _incorrect++;
      _round++;
      if (!_isFinished) _generateNumbers();
    });
  }

  void _restart() {
    setState(() {
      _round = 0;
      _correct = 0;
      _incorrect = 0;
      _generateNumbers();
    });
  }

  Widget _numberBox(int number, bool isLeft) {
    final colors = Theme.of(context).colorScheme;
    return Expanded(
      child: Material(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: _isFinished ? null : () => _onPick(isLeft),
          child: SizedBox(
            height: 140,
            child: Center(
              child: Text(
                '$number',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.w600,
                  color: colors.onPrimaryContainer,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool won = _correct > _incorrect;

    return Scaffold(
      appBar: AppBar(title: const Text('Number Generator')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'Round ${_isFinished ? _totalRounds : _round + 1} of $_totalRounds',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              _isFinished ? 'Game over' : 'Tap the bigger number',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                _numberBox(_leftNumber, true),
                const SizedBox(width: 16),
                _numberBox(_rightNumber, false),
              ],
            ),
            const SizedBox(height: 32),
            Text(
              'Correct: $_correct    Incorrect: $_incorrect',
              style: const TextStyle(fontSize: 18),
            ),
            if (_isFinished) ...[
              const SizedBox(height: 16),
              Text(
                won ? 'You Won' : 'You Lose',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: won ? Colors.green : Colors.red,
                ),
              ),
            ],
            const Spacer(),
            if (_isFinished)
              FilledButton(
                onPressed: _restart,
                child: const Text('Play Again'),
              ),
          ],
        ),
      ),
    );
  }
}