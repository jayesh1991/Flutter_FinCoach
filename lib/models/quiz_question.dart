class QuizOption {
  final String emoji;
  final String label;
  final String description;
  final String type;

  const QuizOption({
    required this.emoji,
    required this.label,
    required this.description,
    required this.type,
  });
}

class QuizQuestion {
  final String question;
  final List<QuizOption> options;

  const QuizQuestion({required this.question, required this.options});
}

const List<QuizQuestion> kQuizQuestions = [
  QuizQuestion(
    question: "You get an unexpected bonus of Rs.5,000. What is your first instinct?",
    options: [
      QuizOption(emoji: '🛍️', label: 'Treat yourself immediately',       description: "You've earned it — go shopping or eat out",    type: 'impulsive'),
      QuizOption(emoji: '🐷', label: 'Put it straight into savings',     description: 'Future-you will be grateful',                  type: 'conservative'),
      QuizOption(emoji: '📊', label: 'Invest or research options',       description: 'Make the money work for you',                  type: 'strategic'),
      QuizOption(emoji: '🤔', label: 'Stress about what to do with it', description: 'Too many options — feels overwhelming',         type: 'anxious'),
    ],
  ),
  QuizQuestion(
    question: "How do you feel about tracking your daily expenses?",
    options: [
      QuizOption(emoji: '📱', label: 'I track every rupee religiously',      description: 'Spreadsheets, apps — the works',            type: 'strategic'),
      QuizOption(emoji: '😅', label: 'I try, but forget after a few days',  description: 'Good intentions, poor follow-through',       type: 'impulsive'),
      QuizOption(emoji: '🙈', label: 'I avoid looking at my spending',       description: 'Ignorance feels like bliss',                type: 'anxious'),
      QuizOption(emoji: '📅', label: 'I check once a month roughly',         description: 'Big picture only',                          type: 'conservative'),
    ],
  ),
  QuizQuestion(
    question: "You see a 30% sale on something you wanted. Your account is low this month.",
    options: [
      QuizOption(emoji: '💳', label: 'Buy it — sales do not last forever',  description: 'FOMO is real, and 30% off is huge',           type: 'impulsive'),
      QuizOption(emoji: '⏳', label: 'Wait for next month when you have funds', description: 'Discipline over instant gratification',   type: 'conservative'),
      QuizOption(emoji: '📋', label: 'Check if it fits the monthly budget',  description: 'Numbers will decide, not emotions',          type: 'strategic'),
      QuizOption(emoji: '🎲', label: 'Ask a friend what they would do',      description: 'You need a second opinion always',           type: 'anxious'),
    ],
  ),
  QuizQuestion(
    question: "Which phrase resonates most with your current money mindset?",
    options: [
      QuizOption(emoji: '🔥', label: 'You only live once',          description: 'Spend freely and enjoy the present',     type: 'impulsive'),
      QuizOption(emoji: '🏰', label: 'Save for a rainy day',        description: 'Security is everything',                 type: 'conservative'),
      QuizOption(emoji: '🚀', label: 'Make money work for you',     description: 'Growth and returns are the goal',        type: 'strategic'),
      QuizOption(emoji: '⚖️', label: 'Balance today and tomorrow', description: 'A little fun, a little saving',           type: 'anxious'),
    ],
  ),
  QuizQuestion(
    question: "When you make a financial mistake, how do you typically react?",
    options: [
      QuizOption(emoji: '😤', label: 'Beat myself up for days',              description: 'Guilt spiral and over-restriction after',      type: 'anxious'),
      QuizOption(emoji: '📝', label: 'Analyse and learn systematically',     description: 'Every mistake is a data point',                type: 'strategic'),
      QuizOption(emoji: '🤷', label: 'Shrug it off and move on',            description: 'Cannot change the past, why dwell',            type: 'impulsive'),
      QuizOption(emoji: '😰', label: 'Feel anxious but unsure how to fix it', description: 'Know something is wrong, lack clarity',      type: 'anxious'),
    ],
  ),
];
