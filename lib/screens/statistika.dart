part of '../main.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final accuracy =
        AppMemory.totalPlayed == 0
            ? 0
            : ((AppMemory.totalCorrect / AppMemory.totalPlayed) * 100).round();

    final items = [
      [
        "Qo'shish quiz",
        AppMemory.getBest(
          MathOperation.add,
          Difficulty.easy,
          GameMode.quiz,
        ).toString(),
      ],
      [
        "Ayirish quiz",
        AppMemory.getBest(
          MathOperation.subtract,
          Difficulty.easy,
          GameMode.quiz,
        ).toString(),
      ],
      [
        "Ko'paytirish tezkor",
        AppMemory.getBest(
          MathOperation.multiply,
          Difficulty.medium,
          GameMode.speed,
        ).toString(),
      ],
      [
        "Bo'lish sanash",
        AppMemory.getBest(
          MathOperation.divide,
          Difficulty.medium,
          GameMode.count,
        ).toString(),
      ],
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Statistika",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          const Text(
            "O'zlashtirish natijalari va umumiy ko'rsatkichlar.",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: statCard(
                  "Jami urinish",
                  AppMemory.totalPlayed.toString(),
                  "🎮",
                ),
              ),
              const SizedBox(width: 12),
              Expanded(child: statCard("Aniqlik", "$accuracy%", "🎯")),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Eng yaxshi natijalar",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 14),
                ...items.map((item) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            item[0],
                            style: const TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE8EDFF),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text(
                            "${item[1]} ball",
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget statCard(String title, String value, String emoji) {
    return Container(
      padding: const EdgeInsets.all(18),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 28)),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14.5,
              color: Colors.black54,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }
}
