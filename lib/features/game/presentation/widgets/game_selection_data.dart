import 'package:flutter/material.dart';

abstract final class GameSelectionData {
  static const subjects = ['English', 'Mathematics'];

  static const colors = [
    Color(0xffffbb45),
    Color(0xff58c7a7),
    Color(0xff5b9dec),
    Color(0xfff07b80),
    Color(0xffad7be5),
    Color(0xff77bd66),
  ];

  static const games = [
    'EAT UP!',
    'ANIMAL QUIZ',
    'MONO JUMP',
    'EAT UP!',
    'PRONUNCIATION',
    'ANIMAL QUIZ',
    'DICTION DERBY',
    'EAT UP!',
  ];

  static const gameImages = [
    'assets/images/eatup.png',
    'assets/images/animal_quiz.png',
    'assets/images/mono_jump.png',
    'assets/images/eatup.png',
    'assets/images/pronounciation.png',
    'assets/images/animal_quiz.png',
    'assets/images/durby.png',
    'assets/images/eatup.png',
  ];
}
