import 'package:flutter/material.dart';

class GameProvider extends ChangeNotifier {
  int _min = 1;
  int _max = 100;
  int _attempts = 7;
  int _currentGuess = 50;
  bool _isGameOver = false;
  String _message = "Piensa un número del 1 al 100.\n¿Es el 50?";

  int get currentGuess => _currentGuess;
  int get attempts => _attempts;
  bool get isGameOver => _isGameOver;
  String get message => _message;

  void startGame() {
    _min = 1;
    _max = 100;
    _attempts = 7;
    _currentGuess = 50;
    _isGameOver = false;
    _message = "Piensa un número del 1 al 100.\n¿Es el $_currentGuess?";
    notifyListeners();
  }

  void respond(String hint) {
    if (_isGameOver) return;

    _attempts--;

    if (hint == 'correct') {
      _isGameOver = true;
      _message = "¡Genial! Adiviné tu número en ${7 - _attempts} intentos. ";
    } else {
      if (hint == 'higher') {
        _min = _currentGuess + 1;
      } else if (hint == 'lower') {
        _max = _currentGuess - 1;
      }

      // Validación por si se introducen respuestas contradictorias
      if (_min > _max) {
        _isGameOver = true;
        _message = "¡Oye! Las pistas se contradicen. ¡Juega limpio! ";
      } else if (_attempts == 0) {
        _isGameOver = true;
        _message = "Me quedé sin intentos... ¡Tú ganas! ";
      } else {
        _currentGuess = (_min + _max) ~/ 2;
        _message = "Me quedan $_attempts intentos.\n¿Es el $_currentGuess?";
      }
    }
    notifyListeners();
  }
}