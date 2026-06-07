import 'package:flutter/material.dart';

enum GameStatus { initial, playing, won, lost }

class MagicNumberProvider extends ChangeNotifier {
  int _attempts = 0;
  int _minValue = 1;
  int _maxValue = 100;
  int _currentGuess = 50;
  final int _maxAttempts = 7;
  GameStatus _status = GameStatus.initial;

  int get attempts => _attempts;
  int get minValue => _minValue;
  int get currentGuess => _currentGuess;
  int get maxValue => _maxValue;
  int get maxAttempts => _maxAttempts;
  GameStatus get status => _status;

  void startGame() {
    _minValue = 1;
    _maxValue = 100;
    _attempts = 0;
    _currentGuess = (_minValue + _maxValue) ~/ 2;
    _status = GameStatus.playing;
    notifyListeners();
  }

  void resetGame() {
    _status = GameStatus.initial;
    notifyListeners();
  }

  void guessHigher() {
    if (_status != GameStatus.playing) return;
    _minValue = _currentGuess + 1;
    _nextRound();
  }

  void guessLower() {
    if (_status != GameStatus.playing) return;
    _maxValue = _currentGuess - 1;
    _nextRound();
  }

  void guessCorrect() {
    if (_status != GameStatus.playing) return;
    _attempts++;
    _status = GameStatus.won;
    notifyListeners();
  }

  void _nextRound() {
    _attempts++;

    if (_minValue > _maxValue || _attempts >= _maxAttempts) {
      _status = GameStatus.lost;
    } else {
      _currentGuess = (_minValue + _maxValue) ~/ 2;
    }
    notifyListeners();
  }
}
