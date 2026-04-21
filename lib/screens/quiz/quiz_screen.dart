import 'package:flutter/material.dart';
import '../../models/quiz_question.dart';
import '../../models/personality_result.dart';
import '../../theme/app_theme.dart';
import '../../widgets/app_card.dart';
import 'quiz_result_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentIndex = 0;
  final List<int?> _selectedOptions = List.filled(kQuizQuestions.length, null);

  bool get _hasSelected => _selectedOptions[_currentIndex] != null;
  bool get _isLast => _currentIndex == kQuizQuestions.length - 1;

  void _selectOption(int optionIndex) {
    setState(() => _selectedOptions[_currentIndex] = optionIndex);
  }

  void _goNext() {
    if (!_hasSelected) return;
    if (_isLast) {
      _submitQuiz();
      return;
    }
    setState(() => _currentIndex++);
  }

  void _goBack() {
    if (_currentIndex > 0) setState(() => _currentIndex--);
  }

  void _submitQuiz() {
    final types = List.generate(kQuizQuestions.length, (i) {
      final selIdx = _selectedOptions[i];
      if (selIdx == null) return 'strategic';
      return kQuizQuestions[i].options[selIdx].type;
    });
    final result = PersonalityResult.fromAnswers(types);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => QuizResultScreen(result: result)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = kQuizQuestions[_currentIndex];
    final progress = (_currentIndex + 1) / kQuizQuestions.length;

    return Scaffold(
      appBar: AppBar(
        leading: _currentIndex > 0
            ? IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
                onPressed: _goBack,
              )
            : null,
        title: Text('Question ${_currentIndex + 1} of ${kQuizQuestions.length}'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                'Money Quiz',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.green,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Progress bar
          AnimatedFractionallySizedBox(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
            widthFactor: progress,
            child: Container(height: 3, color: AppColors.green),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 100),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                transitionBuilder: (child, anim) => FadeTransition(
                  opacity: anim,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0.05, 0),
                      end: Offset.zero,
                    ).animate(anim),
                    child: child,
                  ),
                ),
                child: Column(
                  key: ValueKey(_currentIndex),
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      q.question,
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    const SizedBox(height: 28),
                    ...List.generate(q.options.length, (i) {
                      final opt = q.options[i];
                      final isSelected = _selectedOptions[_currentIndex] == i;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _OptionTile(
                          option: opt,
                          isSelected: isSelected,
                          onTap: () => _selectOption(i),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _hasSelected ? _goNext : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: _hasSelected ? AppColors.green : AppColors.border,
                foregroundColor: _hasSelected ? Colors.white : AppColors.textSecondary,
              ),
              child: Text(_isLast ? 'See My Result →' : 'Continue →'),
            ),
          ),
        ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  final QuizOption option;
  final bool isSelected;
  final VoidCallback onTap;

  const _OptionTile({
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.greenLight : AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.green : AppColors.border,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.green.withOpacity(0.15)
                    : AppColors.background,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(option.emoji, style: const TextStyle(fontSize: 20)),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    option.label,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: isSelected ? AppColors.greenDark : AppColors.textPrimary,
                        ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    option.description,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(Icons.check_circle_rounded, color: AppColors.green, size: 20),
          ],
        ),
      ),
    );
  }
}
