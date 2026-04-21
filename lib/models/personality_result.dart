import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PersonalityResult {
  final String type;
  final String emoji;
  final String title;
  final String description;
  final List<String> strengths;
  final List<String> growthAreas;
  final Color color;
  final Color colorLight;

  const PersonalityResult({
    required this.type,
    required this.emoji,
    required this.title,
    required this.description,
    required this.strengths,
    required this.growthAreas,
    required this.color,
    required this.colorLight,
  });

  static PersonalityResult fromAnswers(List<String> types) {
    final counts = <String, int>{};
    for (final t in types) {
      counts[t] = (counts[t] ?? 0) + 1;
    }
    final dominant = counts.entries.reduce((a, b) => a.value >= b.value ? a : b).key;
    return kPersonalities[dominant] ?? kPersonalities['strategic']!;
  }
}

final Map<String, PersonalityResult> kPersonalities = {
  'strategic': const PersonalityResult(
    type: 'strategic',
    emoji: '🧠',
    title: 'Strategic Thinker',
    description: 'You are data-driven and methodical with money. You research before deciding, focus on long-term growth, and rarely make impulsive purchases. Your biggest challenge is analysis paralysis.',
    strengths: ['Goal-oriented', 'Analytical', 'Disciplined'],
    growthAreas: ['Overthinks decisions', 'Misses short-term joy'],
    color: AppColors.purple,
    colorLight: AppColors.purpleLight,
  ),
  'impulsive': const PersonalityResult(
    type: 'impulsive',
    emoji: '⚡',
    title: 'Spontaneous Spender',
    description: 'You live in the moment and love treating yourself. Money flows freely because you enjoy life. Building small saving habits can channel this energy productively.',
    strengths: ['Enjoys life fully', 'Generous with others', 'Low money anxiety'],
    growthAreas: ['Impulse purchases', 'Low savings rate'],
    color: AppColors.coral,
    colorLight: AppColors.coralLight,
  ),
  'conservative': const PersonalityResult(
    type: 'conservative',
    emoji: '🏰',
    title: 'Cautious Saver',
    description: 'Security is your top priority. You prefer the certainty of savings over risky investments. Gradually exploring low-risk investment options can accelerate your wealth.',
    strengths: ['Strong safety net', 'Debt-averse', 'Reliable budgeter'],
    growthAreas: ['Overly risk-averse', 'May miss growth opportunities'],
    color: AppColors.green,
    colorLight: AppColors.greenLight,
  ),
  'anxious': const PersonalityResult(
    type: 'anxious',
    emoji: '🌱',
    title: 'Mindful Learner',
    description: 'You are aware that your relationship with money needs work and that is the first step. You feel emotions strongly around finances. Building simple routines will reduce your money stress significantly.',
    strengths: ['Self-aware', 'Open to change', 'Empathetic'],
    growthAreas: ['Financial anxiety', 'Indecisiveness', 'Avoidance'],
    color: AppColors.amber,
    colorLight: AppColors.amberLight,
  ),
};
