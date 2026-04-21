import 'package:flutter/material.dart';
import '../../models/personality_result.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_card.dart';
import '../dashboard/dashboard_screen.dart';

class QuizResultScreen extends StatefulWidget {
  final PersonalityResult result;
  const QuizResultScreen({super.key, required this.result});

  @override
  State<QuizResultScreen> createState() => _QuizResultScreenState();
}

class _QuizResultScreenState extends State<QuizResultScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.result;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Your Result'),
        actions: [
          TextButton(
            onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
            child: Text('Retake', style: TextStyle(color: AppColors.green, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnim,
        child: SlideTransition(
          position: _slideAnim,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 32, 20, 100),
            child: Column(
              children: [
                // Personality card
                AppCard(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: r.colorLight,
                          shape: BoxShape.circle,
                        ),
                        child: Center(child: Text(r.emoji, style: const TextStyle(fontSize: 38))),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                        decoration: BoxDecoration(
                          color: r.colorLight,
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: Text(
                          'MONEY PERSONALITY',
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: r.color,
                                letterSpacing: 1.2,
                              ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(r.title, style: Theme.of(context).textTheme.displayLarge),
                      const SizedBox(height: 12),
                      Text(
                        r.description,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: AppColors.textSecondary,
                              height: 1.7,
                            ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Strengths
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        const Text('💪', style: TextStyle(fontSize: 18)),
                        const SizedBox(width: 8),
                        Text('Your Strengths', style: Theme.of(context).textTheme.headlineMedium),
                      ]),
                      const SizedBox(height: 14),
                      ...r.strengths.map((s) => _TraitRow(
                            label: s,
                            color: AppColors.green,
                            colorLight: AppColors.greenLight,
                          )),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Growth areas
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        const Text('🌱', style: TextStyle(fontSize: 18)),
                        const SizedBox(width: 8),
                        Text('Growth Areas', style: Theme.of(context).textTheme.headlineMedium),
                      ]),
                      const SizedBox(height: 14),
                      ...r.growthAreas.map((s) => _TraitRow(
                            label: s,
                            color: AppColors.amber,
                            colorLight: AppColors.amberLight,
                          )),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const DashboardScreen()),
                      (route) => route.isFirst,
                    ),
                    child: const Text('View My Dashboard →'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TraitRow extends StatelessWidget {
  final String label;
  final Color color;
  final Color colorLight;

  const _TraitRow({required this.label, required this.color, required this.colorLight});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(color: colorLight, shape: BoxShape.circle),
            child: Icon(Icons.check_rounded, size: 14, color: color),
          ),
          const SizedBox(width: 12),
          Text(label, style: Theme.of(context).textTheme.titleMedium),
        ],
      ),
    );
  }
}
