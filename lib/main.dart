import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

part 'screens/bosh_sahifa.dart';
part 'screens/mukofotlar.dart';
part 'screens/statistika.dart';

void main() {
  runApp(const MathKidsApp());
}

class MathKidsApp extends StatelessWidget {
  const MathKidsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quvnoq Matematika',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF6C63FF),
        scaffoldBackgroundColor: const Color(0xFFF7F9FF),
      ),
      home: const SplashScreen(),
    );
  }
}

enum MathOperation { add, subtract, multiply, divide }

enum Difficulty { easy, medium, hard }

enum GameMode { quiz, count, speed }

class AppMemory {
  static int totalStars = 0;
  static int totalCoins = 0;
  static int totalCorrect = 0;
  static int totalPlayed = 0;

  static final Map<String, int> bestScores = {};
  static final Set<String> completedModes = {};

  static String makeKey(
    MathOperation op,
    Difficulty difficulty,
    GameMode mode,
  ) {
    return '${op.name}_${difficulty.name}_${mode.name}';
  }

  static int getBest(MathOperation op, Difficulty difficulty, GameMode mode) {
    return bestScores[makeKey(op, difficulty, mode)] ?? 0;
  }

  static void saveBest(
    MathOperation op,
    Difficulty difficulty,
    GameMode mode,
    int score,
  ) {
    final key = makeKey(op, difficulty, mode);
    if (score > (bestScores[key] ?? 0)) {
      bestScores[key] = score;
    }
  }

  static void markModeComplete(
    MathOperation op,
    Difficulty difficulty,
    GameMode mode,
  ) {
    completedModes.add(makeKey(op, difficulty, mode));
  }

  static bool isModeCompleted(
    MathOperation op,
    Difficulty difficulty,
    GameMode mode,
  ) {
    return completedModes.contains(makeKey(op, difficulty, mode));
  }

  static bool isLevelUnlocked(MathOperation op, Difficulty difficulty) {
    if (difficulty == Difficulty.easy) return true;

    if (difficulty == Difficulty.medium) {
      return isModeCompleted(op, Difficulty.easy, GameMode.quiz) &&
          isModeCompleted(op, Difficulty.easy, GameMode.count) &&
          isModeCompleted(op, Difficulty.easy, GameMode.speed);
    }

    if (difficulty == Difficulty.hard) {
      return isModeCompleted(op, Difficulty.medium, GameMode.quiz) &&
          isModeCompleted(op, Difficulty.medium, GameMode.count) &&
          isModeCompleted(op, Difficulty.medium, GameMode.speed);
    }

    return false;
  }
}

class LevelData {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Difficulty difficulty;

  const LevelData({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.difficulty,
  });
}

const List<LevelData> levelList = [
  LevelData(
    title: "Boshlang'ich",
    subtitle: "Oson va quvnoq misollar",
    icon: Icons.sentiment_very_satisfied_rounded,
    color: Color(0xFF4CAF50),
    difficulty: Difficulty.easy,
  ),
  LevelData(
    title: "O'rta",
    subtitle: "Biroz murakkabroq mashqlar",
    icon: Icons.auto_awesome_rounded,
    color: Color(0xFFFF9800),
    difficulty: Difficulty.medium,
  ),
  LevelData(
    title: "Usta",
    subtitle: "Tezlik va aniqlik bosqichi",
    icon: Icons.emoji_events_rounded,
    color: Color(0xFFE91E63),
    difficulty: Difficulty.hard,
  ),
];

class OperationData {
  final MathOperation operation;
  final String title;
  final String subtitle;
  final String emoji;
  final Color color;

  const OperationData({
    required this.operation,
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.color,
  });
}

const List<OperationData> operations = [
  OperationData(
    operation: MathOperation.add,
    title: "Qo'shish",
    subtitle: "Sonlarni birlashtirishni o'rgan",
    emoji: "➕",
    color: Color(0xFF42A5F5),
  ),
  OperationData(
    operation: MathOperation.subtract,
    title: "Ayirish",
    subtitle: "Qancha qolgani top",
    emoji: "➖",
    color: Color(0xFFFF7043),
  ),
  OperationData(
    operation: MathOperation.multiply,
    title: "Ko'paytirish",
    subtitle: "Guruhlab sanashni mashq qil",
    emoji: "✖️",
    color: Color(0xFF66BB6A),
  ),
  OperationData(
    operation: MathOperation.divide,
    title: "Bo'lish",
    subtitle: "Teng taqsimlashni o'rgan",
    emoji: "➗",
    color: Color(0xFFAB47BC),
  ),
];

class CountItem {
  final String emoji;
  final String single;
  final String plural;

  const CountItem({
    required this.emoji,
    required this.single,
    required this.plural,
  });
}

const List<CountItem> countItems = [
  CountItem(emoji: "🍎", single: "olma", plural: "olmalar"),
  CountItem(emoji: "🍌", single: "banan", plural: "bananlar"),
  CountItem(emoji: "🍓", single: "qulupnay", plural: "qulupnaylar"),
  CountItem(emoji: "🍇", single: "uzum", plural: "uzumlar"),
  CountItem(emoji: "🐶", single: "kuchuk", plural: "kuchuklar"),
  CountItem(emoji: "🐱", single: "mushuk", plural: "mushuklar"),
  CountItem(emoji: "🐦", single: "qush", plural: "qushlar"),
  CountItem(emoji: "🐴", single: "ot", plural: "otlar"),
  CountItem(emoji: "🐮", single: "sigir", plural: "sigirlar"),
  CountItem(emoji: "🚗", single: "mashina", plural: "mashinalar"),
  CountItem(emoji: "🏠", single: "uy", plural: "uylar"),
  CountItem(emoji: "🌳", single: "daraxt", plural: "daraxtlar"),
];

class QuestionModel {
  final String title;
  final String expression;
  final int correctAnswer;
  final List<int> options;
  final String tip;
  final int? leftVisual;
  final int? rightVisual;
  final String? emoji;
  final String? objectPlural;

  const QuestionModel({
    required this.title,
    required this.expression,
    required this.correctAnswer,
    required this.options,
    required this.tip,
    this.leftVisual,
    this.rightVisual,
    this.emoji,
    this.objectPlural,
  });
}
