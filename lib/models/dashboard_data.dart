import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SpendCategory {
  final String name;
  final String emoji;
  final double amount;
  final double budgetAmount;
  final Color color;

  const SpendCategory({
    required this.name,
    required this.emoji,
    required this.amount,
    required this.budgetAmount,
    required this.color,
  });

  double get percentage => (amount / budgetAmount).clamp(0.0, 1.0);
}

class Goal {
  final String name;
  final String emoji;
  final double saved;
  final double target;
  final Color color;

  const Goal({
    required this.name,
    required this.emoji,
    required this.saved,
    required this.target,
    required this.color,
  });

  double get progress => (saved / target).clamp(0.0, 1.0);
  int get progressPercent => (progress * 100).round();
}

class Challenge {
  final String emoji;
  final String title;
  final String subtitle;
  final int xp;
  final Color color;
  final Color colorLight;
  final int progress;
  final int total;

  const Challenge({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.xp,
    required this.color,
    required this.colorLight,
    required this.progress,
    required this.total,
  });
}

class WeeklySpend {
  final String day;
  final double amount;

  const WeeklySpend(this.day, this.amount);
}

// ── Mock data ──

const kSpendCategories = [
  SpendCategory(name: 'Food & Dining',  emoji: '🍔', amount: 4320, budgetAmount: 6000, color: AppColors.coral),
  SpendCategory(name: 'Entertainment', emoji: '🎬', amount: 2700, budgetAmount: 3000, color: AppColors.purple),
  SpendCategory(name: 'Transport',     emoji: '🚌', amount: 2280, budgetAmount: 3000, color: AppColors.green),
  SpendCategory(name: 'Shopping',      emoji: '🛍️', amount: 3300, budgetAmount: 4000, color: AppColors.amber),
  SpendCategory(name: 'Subscriptions', emoji: '📱', amount: 1680, budgetAmount: 2000, color: Color(0xFF888780)),
];

const kGoals = [
  Goal(name: 'Emergency Fund', emoji: '🛡️', saved: 31500, target: 50000, color: AppColors.green),
  Goal(name: 'New Laptop',     emoji: '💻', saved: 26000, target: 65000, color: AppColors.purple),
  Goal(name: 'Trip to Goa',   emoji: '🏖️', saved: 3600,  target: 18000, color: AppColors.amber),
];

const kChallenges = [
  Challenge(
    emoji: '🎯', title: 'No-spend Weekends',
    subtitle: '3 of 4 weekends done this month',
    xp: 50, progress: 3, total: 4,
    color: AppColors.green, colorLight: AppColors.greenLight,
  ),
  Challenge(
    emoji: '🍳', title: 'Cook at home 5 days',
    subtitle: '2 of 5 days completed this week',
    xp: 30, progress: 2, total: 5,
    color: AppColors.amber, colorLight: AppColors.amberLight,
  ),
  Challenge(
    emoji: '💰', title: 'Save Rs.2,000 this week',
    subtitle: 'Rs.840 saved so far',
    xp: 75, progress: 1, total: 3,
    color: AppColors.coral, colorLight: AppColors.coralLight,
  ),
];

const kWeeklySpend = [
  WeeklySpend('Mon', 8200),
  WeeklySpend('Tue', 11400),
  WeeklySpend('Wed', 9600),
  WeeklySpend('Thu', 14200),
  WeeklySpend('Fri', 10800),
  WeeklySpend('Sat', 12100),
  WeeklySpend('Sun', 14200),
];
