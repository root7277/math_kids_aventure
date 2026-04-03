part of '../main.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 7), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6C63FF), Color(0xFF8E97FD), Color(0xFFB8C0FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("🧠", style: TextStyle(fontSize: 90)),
            SizedBox(height: 20),
            Text(
              "Quvnoq Matematika",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            Text(
              "O'rgan, o'yna va yulduz yig'",
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 30),
            CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int pageIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [_homePage(), const RewardsScreen(), const StatsScreen()];

    return Scaffold(
      body: SafeArea(child: pages[pageIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: pageIndex,
        onDestinationSelected: (value) {
          setState(() {
            pageIndex = value;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_rounded),
            label: "Bosh sahifa",
          ),
          NavigationDestination(
            icon: Icon(Icons.workspace_premium_rounded),
            label: "Mukofotlar",
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_rounded),
            label: "Statistika",
          ),
        ],
      ),
    );
  }

  Widget _homePage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _heroSection(),
          const SizedBox(height: 20),
          const Text(
            "Arifmetik bo'limlar",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 14),
          GridView.builder(
            itemCount: operations.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 0.82,
            ),
            itemBuilder: (context, index) {
              final item = operations[index];
              return Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                child: InkWell(
                  borderRadius: BorderRadius.circular(28),
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LevelSelectionScreen(operation: item),
                      ),
                    );
                    setState(() {});
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 16,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: item.color.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Text(
                            item.emoji,
                            style: const TextStyle(fontSize: 34),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          item.title,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item.subtitle,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          style: const TextStyle(
                            fontSize: 13.2,
                            color: Colors.black54,
                            fontWeight: FontWeight.w600,
                            height: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          _dailyChallengeCard(),
          const SizedBox(height: 20),
          _tipsCard(),
        ],
      ),
    );
  }

  Widget _heroSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6C63FF), Color(0xFF8E97FD)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Text("🎮", style: TextStyle(fontSize: 40)),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  "Salom, kichkina matematik!",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            "O'yin orqali qo'shish, ayirish, ko'paytirish va bo'lishni o'rgan.",
            style: TextStyle(
              fontSize: 15,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _heroStat("⭐", "Yulduz", AppMemory.totalStars.toString()),
              _heroStat("🪙", "Tanga", AppMemory.totalCoins.toString()),
              _heroStat("✅", "To'g'ri", AppMemory.totalCorrect.toString()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _heroStat(String emoji, String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.85),
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _dailyChallengeCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.flash_on_rounded, color: Colors.orange, size: 30),
              SizedBox(width: 10),
              Text(
                "Kunlik mini chaqiriq",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            "Bugun 10 ta aralash savolga javob ber va bonus tangalarni qo'lga kirit.",
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DailyChallengeScreen()),
              );
              setState(() {});
            },
            icon: const Icon(Icons.play_arrow_rounded),
            label: const Text("Boshlash"),
            style: FilledButton.styleFrom(
              minimumSize: const Size(double.infinity, 54),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tipsCard() {
    const tips = [
      "👀 Rasmlarga qarab sanash bolaga misolni tez tushunishga yordam beradi.",
      "⭐ Ketma-ket to'g'ri javoblar ko'proq yulduz olib keladi.",
      "🏆 Uchala rejimni tugatib keyingi darajani oching.",
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Foydali maslahatlar",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
          ),
          SizedBox(height: 12),
          Text(
            tips[0],
            style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 10),
          Text(
            tips[1],
            style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 10),
          Text(
            tips[2],
            style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class DailyChallengeScreen extends StatelessWidget {
  const DailyChallengeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GameScreen(
      operation: operations[0],
      difficulty: Difficulty.easy,
      mode: GameMode.speed,
      isDailyChallenge: true,
      mixedOperations: true,
    );
  }
}

class LevelSelectionScreen extends StatefulWidget {
  final OperationData operation;

  const LevelSelectionScreen({super.key, required this.operation});

  @override
  State<LevelSelectionScreen> createState() => _LevelSelectionScreenState();
}

class _LevelSelectionScreenState extends State<LevelSelectionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.operation.title), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    widget.operation.color,
                    widget.operation.color.withValues(alpha: 0.70),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.operation.emoji,
                    style: const TextStyle(fontSize: 46),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.operation.title,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.operation.subtitle,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.95),
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            ...List.generate(levelList.length, (index) {
              final level = levelList[index];
              final unlocked = AppMemory.isLevelUnlocked(
                widget.operation.operation,
                level.difficulty,
              );

              return Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: level.color.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Icon(level.icon, color: level.color),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                level.title,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                level.subtitle,
                                style: const TextStyle(
                                  color: Colors.black54,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          unlocked
                              ? Icons.lock_open_rounded
                              : Icons.lock_rounded,
                          color: unlocked ? Colors.green : Colors.grey,
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: _ModeButton(
                            text: 'Quiz',
                            color: widget.operation.color,
                            isFilled: false,
                            isDone: AppMemory.isModeCompleted(
                              widget.operation.operation,
                              level.difficulty,
                              GameMode.quiz,
                            ),
                            enabled: unlocked,
                            onTap:
                                unlocked
                                    ? () async {
                                      await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (_) => GameScreen(
                                                operation: widget.operation,
                                                difficulty: level.difficulty,
                                                mode: GameMode.quiz,
                                              ),
                                        ),
                                      );
                                      setState(() {});
                                    }
                                    : null,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _ModeButton(
                            text: 'Sanash',
                            color: widget.operation.color,
                            isFilled: false,
                            isDone: AppMemory.isModeCompleted(
                              widget.operation.operation,
                              level.difficulty,
                              GameMode.count,
                            ),
                            enabled: unlocked,
                            onTap:
                                unlocked
                                    ? () async {
                                      await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (_) => GameScreen(
                                                operation: widget.operation,
                                                difficulty: level.difficulty,
                                                mode: GameMode.count,
                                              ),
                                        ),
                                      );
                                      setState(() {});
                                    }
                                    : null,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _ModeButton(
                            text: 'Tezkor',
                            color: widget.operation.color,
                            isFilled: true,
                            isDone: AppMemory.isModeCompleted(
                              widget.operation.operation,
                              level.difficulty,
                              GameMode.speed,
                            ),
                            enabled: unlocked,
                            onTap:
                                unlocked
                                    ? () async {
                                      await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (_) => GameScreen(
                                                operation: widget.operation,
                                                difficulty: level.difficulty,
                                                mode: GameMode.speed,
                                              ),
                                        ),
                                      );
                                      setState(() {});
                                    }
                                    : null,
                          ),
                        ),
                      ],
                    ),
                    if (!unlocked)
                      const Padding(
                        padding: EdgeInsets.only(top: 10),
                        child: Text(
                          "Oldingi darajadagi Quiz, Sanash va Tezkor rejimlarini tugating.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12.5,
                            color: Colors.black54,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _ModeButton extends StatelessWidget {
  final String text;
  final Color color;
  final bool isFilled;
  final bool isDone;
  final bool enabled;
  final VoidCallback? onTap;

  const _ModeButton({
    required this.text,
    required this.color,
    required this.isFilled,
    required this.isDone,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final label = isDone ? "$text ✓" : text;

    final ButtonStyle style =
        isFilled
            ? FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(46),
              backgroundColor: enabled ? color : Colors.grey.shade300,
              foregroundColor: enabled ? Colors.white : Colors.black45,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8),
            )
            : OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(46),
              foregroundColor: enabled ? color : Colors.black45,
              side: BorderSide(
                color: enabled ? color.withValues(alpha: 0.45) : Colors.grey,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 8),
            );

    final child = FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(
        label,
        maxLines: 1,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
      ),
    );

    return isFilled
        ? FilledButton(
          onPressed: enabled ? onTap : null,
          style: style,
          child: child,
        )
        : OutlinedButton(
          onPressed: enabled ? onTap : null,
          style: style,
          child: child,
        );
  }
}

class GameScreen extends StatefulWidget {
  final OperationData operation;
  final Difficulty difficulty;
  final GameMode mode;
  final bool isDailyChallenge;
  final bool mixedOperations;

  const GameScreen({
    super.key,
    required this.operation,
    required this.difficulty,
    required this.mode,
    this.isDailyChallenge = false,
    this.mixedOperations = false,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final Random random = Random();

  late QuestionModel currentQuestion;
  int score = 0;
  int stars = 0;
  int coins = 0;
  int streak = 0;
  int questionIndex = 1;
  final int totalQuestions = 10;

  bool answered = false;
  int? selectedAnswer;
  String feedback = "";
  Color feedbackColor = Colors.transparent;

  int remainingSeconds = 60;
  Timer? timer;
  MathOperation? currentOperationUsed;

  @override
  void initState() {
    super.initState();
    currentQuestion = generateQuestion();
    if (widget.mode == GameMode.speed || widget.isDailyChallenge) {
      startTimer();
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (remainingSeconds <= 1) {
        timer.cancel();
        finishGame();
      } else {
        setState(() {
          remainingSeconds--;
        });
      }
    });
  }

  OperationData getOperationData(MathOperation op) {
    return operations.firstWhere((e) => e.operation == op);
  }

  MathOperation pickOperation() {
    if (widget.mixedOperations) {
      final all = MathOperation.values;
      return all[random.nextInt(all.length)];
    }
    return widget.operation.operation;
  }

  QuestionModel generateQuestion() {
    final range = switch (widget.difficulty) {
      Difficulty.easy => 10,
      Difficulty.medium => 20,
      Difficulty.hard => 50,
    };

    final currentOp = pickOperation();
    currentOperationUsed = currentOp;

    late int a;
    late int b;
    late int answer;
    late String expression;
    late String title;
    late String tip;

    int? leftVisual;
    int? rightVisual;

    final randomItem = countItems[random.nextInt(countItems.length)];
    String emoji = randomItem.emoji;
    String objectPlural = randomItem.plural;

    switch (currentOp) {
      case MathOperation.add:
        a = random.nextInt(range) + 1;
        b = random.nextInt(range) + 1;
        answer = a + b;
        expression = "$a + $b = ?";
        title = "Qo'shib toping";
        tip =
            widget.mode == GameMode.count
                ? "$a ta ${randomItem.plural} va $b ta ${randomItem.plural} birlashsa jami nechta bo'ladi?"
                : "$a ta va $b ta birlashsa jami nechta bo'ladi?";
        leftVisual = a;
        rightVisual = b;
        break;

      case MathOperation.subtract:
        a = random.nextInt(range) + 2;
        b = random.nextInt(a) + 1;
        answer = a - b;
        expression = "$a - $b = ?";
        title = "Ayirib toping";
        tip =
            widget.mode == GameMode.count
                ? "$a ta ${randomItem.plural}dan $b tasi ketdi. Qancha qoldi?"
                : "$a ta narsadan $b tasi ketdi. Qancha qoldi?";
        leftVisual = a;
        rightVisual = b;
        break;

      case MathOperation.multiply:
        final max =
            widget.difficulty == Difficulty.hard
                ? 10
                : widget.difficulty == Difficulty.medium
                ? 6
                : 5;
        a = random.nextInt(max) + 1;
        b = random.nextInt(max) + 1;
        answer = a * b;
        expression = "$a × $b = ?";
        title = "Ko'paytirib toping";
        tip =
            widget.mode == GameMode.count
                ? "$a ta guruh bor, har birida $b tadan ${randomItem.plural}. Jami nechta?"
                : "$a ta guruh, har birida $b tadan. Jami nechta?";
        leftVisual = a;
        rightVisual = b;
        break;

      case MathOperation.divide:
        final divisor =
            random.nextInt(widget.difficulty == Difficulty.hard ? 9 : 5) + 2;
        final quotient =
            random.nextInt(widget.difficulty == Difficulty.hard ? 10 : 6) + 1;
        a = divisor * quotient;
        b = divisor;
        answer = quotient;
        expression = "$a ÷ $b = ?";
        title = "Bo'lib toping";
        tip =
            widget.mode == GameMode.count
                ? "$a ta ${randomItem.plural}ni $b ta guruhga teng bo'lsak, har bir guruhda nechta bo'ladi?"
                : "$a ta narsani $b ta guruhga teng bo'lsak, har birida nechta bo'ladi?";
        leftVisual = a;
        rightVisual = b;
        break;
    }

    return QuestionModel(
      title: title,
      expression: expression,
      correctAnswer: answer,
      options: generateOptions(answer),
      tip: tip,
      leftVisual: leftVisual,
      rightVisual: rightVisual,
      emoji: widget.mode == GameMode.count ? emoji : null,
      objectPlural: widget.mode == GameMode.count ? objectPlural : null,
    );
  }

  List<int> generateOptions(int correct) {
    final set = <int>{correct};
    while (set.length < 4) {
      final delta = random.nextInt(8) + 1;
      final sign = random.nextBool() ? 1 : -1;
      final value = max(0, correct + delta * sign);
      set.add(value);
    }
    final list = set.toList();
    list.shuffle();
    return list;
  }

  void checkAnswer(int answer) {
    if (answered) return;

    final isCorrect = answer == currentQuestion.correctAnswer;

    setState(() {
      answered = true;
      selectedAnswer = answer;
      AppMemory.totalPlayed++;

      if (isCorrect) {
        score += 10;
        streak++;
        stars += streak >= 3 ? 2 : 1;
        coins += 5 + (streak >= 3 ? 3 : 0);
        AppMemory.totalCorrect++;
        feedback =
            streak >= 3
                ? "Ajoyib! Combo davom etmoqda!"
                : "Zo'r! To'g'ri javob!";
        feedbackColor = Colors.green;
      } else {
        streak = 0;
        feedback =
            "Yana urinib ko'r! To'g'ri javob ${currentQuestion.correctAnswer}";
        feedbackColor = Colors.redAccent;
      }
    });

    Future.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) return;

      if (widget.mode != GameMode.speed && !widget.isDailyChallenge) {
        if (questionIndex >= totalQuestions) {
          finishGame();
          return;
        }
      } else {
        if (questionIndex >= totalQuestions) {
          finishGame();
          return;
        }
      }

      setState(() {
        questionIndex++;
        answered = false;
        selectedAnswer = null;
        feedback = "";
        feedbackColor = Colors.transparent;
        currentQuestion = generateQuestion();
      });
    });
  }

  void finishGame() {
    timer?.cancel();

    int bonusStars = 0;
    int bonusCoins = 0;

    if (score >= 70) {
      bonusStars += 3;
      bonusCoins += 20;
    } else if (score >= 40) {
      bonusStars += 2;
      bonusCoins += 10;
    } else {
      bonusStars += 1;
      bonusCoins += 5;
    }

    if (widget.isDailyChallenge && score >= 80) {
      bonusStars += 2;
      bonusCoins += 15;
    }

    final earnedStars = stars + bonusStars;
    final earnedCoins = coins + bonusCoins;

    AppMemory.totalStars += earnedStars;
    AppMemory.totalCoins += earnedCoins;

    if (!widget.mixedOperations) {
      AppMemory.saveBest(
        widget.operation.operation,
        widget.difficulty,
        widget.mode,
        score,
      );

      if (score >= 60) {
        AppMemory.markModeComplete(
          widget.operation.operation,
          widget.difficulty,
          widget.mode,
        );
      }
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (_) => ResultDialog(
            score: score,
            stars: earnedStars,
            coins: earnedCoins,
            isChallenge: widget.isDailyChallenge,
            onReplay: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder:
                      (_) => GameScreen(
                        operation: widget.operation,
                        difficulty: widget.difficulty,
                        mode: widget.mode,
                        isDailyChallenge: widget.isDailyChallenge,
                        mixedOperations: widget.mixedOperations,
                      ),
                ),
              );
            },
            onHome: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
          ),
    );
  }

  String difficultyText(Difficulty difficulty) {
    switch (difficulty) {
      case Difficulty.easy:
        return "Boshlang'ich";
      case Difficulty.medium:
        return "O'rta";
      case Difficulty.hard:
        return "Usta";
    }
  }

  String modeText(GameMode mode) {
    switch (mode) {
      case GameMode.quiz:
        return "Quiz";
      case GameMode.count:
        return "Sanash";
      case GameMode.speed:
        return "Tezkor";
    }
  }

  @override
  Widget build(BuildContext context) {
    final progress = (questionIndex / totalQuestions).clamp(0.0, 1.0);
    final titleText =
        widget.isDailyChallenge
            ? "Kunlik chaqiriq"
            : "${widget.operation.title} - ${modeText(widget.mode)}";

    return Scaffold(
      appBar: AppBar(title: Text(titleText), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(child: topStat("⭐", "Yulduz", stars.toString())),
                const SizedBox(width: 10),
                Expanded(child: topStat("🪙", "Tanga", coins.toString())),
                const SizedBox(width: 10),
                Expanded(child: topStat("🔥", "Combo", streak.toString())),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.mode == GameMode.speed ||
                                  widget.isDailyChallenge
                              ? "Savol $questionIndex / $totalQuestions   •   Vaqt: $remainingSeconds soniya"
                              : "Savol $questionIndex / $totalQuestions",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      Chip(label: Text(difficultyText(widget.difficulty))),
                    ],
                  ),
                  const SizedBox(height: 10),
                  LinearProgressIndicator(
                    value: progress,
                    minHeight: 12,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            buildQuestionCard(),
            const SizedBox(height: 16),
            if (feedback.isNotEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: feedbackColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: feedbackColor.withValues(alpha: 0.28),
                  ),
                ),
                child: Text(
                  feedback,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w800,
                    color: feedbackColor,
                  ),
                ),
              ),
            const SizedBox(height: 10),
            GridView.builder(
              itemCount: currentQuestion.options.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 1.5,
              ),
              itemBuilder: (context, index) {
                final option = currentQuestion.options[index];
                final isCorrect = option == currentQuestion.correctAnswer;
                final isSelected = option == selectedAnswer;

                Color bg = Colors.white;
                Color borderColor = Colors.transparent;

                if (answered) {
                  if (isCorrect) {
                    bg = Colors.green.shade100;
                    borderColor = Colors.green;
                  } else if (isSelected) {
                    bg = Colors.red.shade100;
                    borderColor = Colors.redAccent;
                  }
                }

                return Material(
                  color: bg,
                  borderRadius: BorderRadius.circular(24),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(24),
                    onTap: () => checkAnswer(option),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: borderColor, width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          option.toString(),
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            if (widget.mode != GameMode.speed && !widget.isDailyChallenge)
              FilledButton.icon(
                onPressed:
                    answered
                        ? null
                        : () {
                          setState(() {
                            feedback = "Maslahat: ${currentQuestion.tip}";
                            feedbackColor = Colors.blue;
                          });
                        },
                icon: const Icon(Icons.lightbulb_rounded),
                label: const Text("Yordam ber"),
                style: FilledButton.styleFrom(
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget topStat(String emoji, String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black54,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildQuestionCard() {
    final currentOp =
        widget.mixedOperations && currentOperationUsed != null
            ? getOperationData(currentOperationUsed!)
            : widget.operation;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          if (widget.mixedOperations)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: currentOp.color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                "${currentOp.emoji} ${currentOp.title}",
                style: TextStyle(
                  color: currentOp.color,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          Text(
            currentQuestion.title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          Text(
            currentQuestion.tip,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w600,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 16),
          if (widget.mode == GameMode.count &&
              currentQuestion.leftVisual != null &&
              currentQuestion.rightVisual != null)
            buildVisualBlock(),
          const SizedBox(height: 18),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFE8EDFF), Color(0xFFF3E8FF)],
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Text(
              currentQuestion.expression,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w900),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildVisualBlock() {
    final left = currentQuestion.leftVisual ?? 0;
    final right = currentQuestion.rightVisual ?? 0;
    final emoji = currentQuestion.emoji ?? "⭐";

    List<Widget> buildItems(int count) {
      final visible = min(count, 12);
      return List.generate(
        visible,
        (_) => Padding(
          padding: const EdgeInsets.all(2),
          child: Text(emoji, style: const TextStyle(fontSize: 20)),
        ),
      );
    }

    String sign = "";
    if (currentQuestion.expression.contains("+")) sign = "+";
    if (currentQuestion.expression.contains("-")) sign = "-";
    if (currentQuestion.expression.contains("×")) sign = "×";
    if (currentQuestion.expression.contains("÷")) sign = "÷";

    return Column(
      children: [
        Wrap(alignment: WrapAlignment.center, children: buildItems(left)),
        const SizedBox(height: 8),
        Text(
          sign,
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 8),
        Wrap(alignment: WrapAlignment.center, children: buildItems(right)),
      ],
    );
  }
}

class ResultDialog extends StatelessWidget {
  final int score;
  final int stars;
  final int coins;
  final bool isChallenge;
  final VoidCallback onReplay;
  final VoidCallback onHome;

  const ResultDialog({
    super.key,
    required this.score,
    required this.stars,
    required this.coins,
    required this.isChallenge,
    required this.onReplay,
    required this.onHome,
  });

  @override
  Widget build(BuildContext context) {
    final title =
        score >= 80
            ? "Ajoyib natija!"
            : score >= 50
            ? "Yaxshi ish!"
            : "Davom eting!";

    final emoji =
        score >= 80
            ? "🏆"
            : score >= 50
            ? "🌟"
            : "💪";

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 58)),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 8),
            Text(
              isChallenge
                  ? "Kunlik chaqiriq yakunlandi!"
                  : "Mashq muvaffaqiyatli tugadi.",
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                color: Colors.black54,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(child: miniCard("Ball", score.toString(), "📊")),
                const SizedBox(width: 10),
                Expanded(child: miniCard("Yulduz", stars.toString(), "⭐")),
                const SizedBox(width: 10),
                Expanded(child: miniCard("Tanga", coins.toString(), "🪙")),
              ],
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: onReplay,
              icon: const Icon(Icons.replay_rounded),
              label: const Text("Qayta o'ynash"),
              style: FilledButton.styleFrom(
                minimumSize: const Size(double.infinity, 54),
              ),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: onHome,
              icon: const Icon(Icons.home_rounded),
              label: const Text("Bosh sahifa"),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 54),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget miniCard(String label, String value, String emoji) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F8FF),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black54,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
