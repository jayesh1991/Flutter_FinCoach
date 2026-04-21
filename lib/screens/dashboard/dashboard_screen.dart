import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../models/dashboard_data.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _barAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _barAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Text('Fin', style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w800)),
            Text('Coach', style: TextStyle(color: AppColors.green, fontWeight: FontWeight.w800)),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              radius: 17,
              backgroundColor: AppColors.greenLight,
              child: Text(
                'ZA',
                style: TextStyle(
                  color: AppColors.greenDark,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
      body: AnimatedBuilder(
        animation: _barAnim,
        builder: (context, _) {
          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Greeting
                Text(
                  'Good morning, Zafar 👋',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  'Your financial health this week',
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                const SizedBox(height: 20),

                // Score cards
                _ScoreCards(barAnim: _barAnim),

                const SizedBox(height: 20),

                // AI Insight strip
                _InsightStrip(),

                const SizedBox(height: 20),

                // Spending breakdown
                SectionLabel('Spending Breakdown'),
                AppCard(
                  child: Column(
                    children: [
                      ...kSpendCategories.map((cat) => Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: _SpendBar(category: cat, anim: _barAnim),
                          )),
                      const SizedBox(height: 8),
                      _WeeklyBarChart(),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Goals
                SectionLabel('Goal Progress'),
                AppCard(
                  child: Column(
                    children: kGoals.map((goal) => Padding(
                          padding: const EdgeInsets.only(bottom: 18),
                          child: _GoalRow(goal: goal, anim: _barAnim),
                        )).toList(),
                  ),
                ),

                const SizedBox(height: 20),

                // Challenges
                SectionLabel('Active Challenges'),
                ...kChallenges.map((c) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _ChallengeCard(challenge: c),
                    )),

                const SizedBox(height: 20),

                // Week streak
                SectionLabel('This Week\'s Check-ins'),
                _WeekStreak(),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ── Score Cards ──────────────────────────────────
class _ScoreCards extends StatelessWidget {
  final Animation<double> barAnim;
  const _ScoreCards({required this.barAnim});

  @override
  Widget build(BuildContext context) {
    final cards = [
      {'label': 'Health Score', 'value': '78', 'change': '↑ +4 this week', 'up': true,  'color': AppColors.green},
      {'label': 'Monthly Spend','value': '₹14.2k','change': '↑ ₹1.1k over budget','up': false,'color': AppColors.coral},
      {'label': 'Savings Goal', 'value': '63%',  'change': '↑ 8% from last month', 'up': true,  'color': AppColors.green},
      {'label': 'Day Streak',   'value': '12 🔥','change': 'days active',           'up': true,  'color': AppColors.amber},
    ];

    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.7,
      children: cards.map((c) {
        final isUp = c['up'] as bool;
        final color = c['color'] as Color;
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(c['label'] as String,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        letterSpacing: 0.5, color: AppColors.textSecondary)),
              Text(c['value'] as String,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(color: color)),
              Text(c['change'] as String,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: isUp ? AppColors.green : AppColors.coral,
                        fontWeight: FontWeight.w500, fontSize: 11)),
            ],
          ),
        );
      }).toList(),
    );
  }
}

// ── AI Insight Strip ─────────────────────────────
class _InsightStrip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.green, AppColors.greenDark],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Text('💡', style: TextStyle(fontSize: 24)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'AI Insight: Emotional spending detected',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 4),
                Text(
                  'You spent Rs.2,400 on food delivery on 3 late-night Tuesdays — a stress-spending pattern.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white.withOpacity(0.35)),
            ),
            child: Text('Analyse', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

// ── Spend Bar ────────────────────────────────────
class _SpendBar extends StatelessWidget {
  final SpendCategory category;
  final Animation<double> anim;

  const _SpendBar({required this.category, required this.anim});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(category.emoji, style: const TextStyle(fontSize: 16)),
            const SizedBox(width: 8),
            Expanded(
              child: Text(category.name, style: Theme.of(context).textTheme.titleMedium),
            ),
            Text(
              '₹${category.amount.toStringAsFixed(0)}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(99),
          child: LinearProgressIndicator(
            value: category.percentage * anim.value,
            backgroundColor: AppColors.background,
            valueColor: AlwaysStoppedAnimation(category.color),
            minHeight: 6,
          ),
        ),
      ],
    );
  }
}

// ── Weekly Bar Chart ─────────────────────────────
class _WeeklyBarChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final maxY = kWeeklySpend.map((e) => e.amount).reduce((a, b) => a > b ? a : b);
    return SizedBox(
      height: 80,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: maxY * 1.15,
          barTouchData: BarTouchData(enabled: false),
          titlesData: FlTitlesData(
            leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (val, meta) {
                  final day = kWeeklySpend[val.toInt()].day;
                  return Text(day, style: const TextStyle(fontSize: 10, color: AppColors.textSecondary));
                },
              ),
            ),
          ),
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(show: false),
          barGroups: kWeeklySpend.asMap().entries.map((e) {
            final isToday = e.key == kWeeklySpend.length - 1;
            return BarChartGroupData(x: e.key, barRods: [
              BarChartRodData(
                toY: e.value.amount,
                color: isToday ? AppColors.green : AppColors.border,
                width: 16,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
              ),
            ]);
          }).toList(),
        ),
      ),
    );
  }
}

// ── Goal Row ─────────────────────────────────────
class _GoalRow extends StatelessWidget {
  final Goal goal;
  final Animation<double> anim;

  const _GoalRow({required this.goal, required this.anim});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(goal.emoji, style: const TextStyle(fontSize: 16)),
            const SizedBox(width: 8),
            Expanded(child: Text(goal.name, style: Theme.of(context).textTheme.titleMedium)),
            Text(
              '${goal.progressPercent}% of ₹${(goal.target / 1000).toStringAsFixed(0)}k',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(99),
          child: LinearProgressIndicator(
            value: goal.progress * anim.value,
            backgroundColor: AppColors.background,
            valueColor: AlwaysStoppedAnimation(goal.color),
            minHeight: 8,
          ),
        ),
      ],
    );
  }
}

// ── Challenge Card ───────────────────────────────
class _ChallengeCard extends StatelessWidget {
  final Challenge challenge;
  const _ChallengeCard({required this.challenge});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: challenge.colorLight,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(child: Text(challenge.emoji, style: const TextStyle(fontSize: 20))),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(challenge.title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 2),
                Text(challenge.subtitle, style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: LinearProgressIndicator(
                    value: challenge.progress / challenge.total,
                    backgroundColor: challenge.colorLight,
                    valueColor: AlwaysStoppedAnimation(challenge.color),
                    minHeight: 4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: challenge.colorLight,
              borderRadius: BorderRadius.circular(99),
            ),
            child: Text(
              '+${challenge.xp} XP',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: challenge.color,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Week Streak ──────────────────────────────────
class _WeekStreak extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    // 0=done, 1=today, 2=pending
    final states = [0, 0, 0, 1, 2, 2, 2];

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: List.generate(7, (i) {
              final state = states[i];
              Color bg;
              Color fg;
              if (state == 0) { bg = AppColors.greenLight; fg = AppColors.greenDark; }
              else if (state == 1) { bg = AppColors.green; fg = Colors.white; }
              else { bg = AppColors.background; fg = AppColors.textSecondary; }

              return Expanded(
                child: Container(
                  margin: EdgeInsets.only(right: i < 6 ? 6 : 0),
                  height: 36,
                  decoration: BoxDecoration(
                    color: bg,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      days[i],
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: fg),
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 14),
          RichText(
            text: TextSpan(
              style: Theme.of(context).textTheme.bodyMedium,
              children: [
                const TextSpan(text: 'You\'ve logged in 4 days this week. Hit a 14-day streak to earn the '),
                TextSpan(
                  text: 'Gold Saver',
                  style: const TextStyle(color: AppColors.amber, fontWeight: FontWeight.w600, fontSize: 13),
                ),
                const TextSpan(text: ' badge.'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
