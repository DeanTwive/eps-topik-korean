class UserProgress {
  final int totalWordsLearned;
  final int totalConsonantsMastered;
  final int currentStreak;
  final int longestStreak;
  final List<String> achievements;
  final List<SessionHistory> sessionHistory;

  UserProgress({
    required this.totalWordsLearned,
    required this.totalConsonantsMastered,
    required this.currentStreak,
    required this.longestStreak,
    required this.achievements,
    required this.sessionHistory,
  });

  factory UserProgress.fromJson(Map<String, dynamic> json) {
    return UserProgress(
      totalWordsLearned: json['totalWordsLearned'],
      totalConsonantsMastered: json['totalConsonantsMastered'],
      currentStreak: json['currentStreak'],
      longestStreak: json['longestStreak'],
      achievements: List<String>.from(json['achievements']),
      sessionHistory: (json['sessionHistory'] as List)
          .map((item) => SessionHistory.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalWordsLearned': totalWordsLearned,
      'totalConsonantsMastered': totalConsonantsMastered,
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      'achievements': achievements,
      'sessionHistory': sessionHistory.map((session) => session.toJson()).toList(),
    };
  }
}

class SessionHistory {
  final DateTime date;
  final int wordsReviewed;
  final int consonantsPracticed;
  final Duration timeSpent;

  SessionHistory({
    required this.date,
    required this.wordsReviewed,
    required this.consonantsPracticed,
    required this.timeSpent,
  });

  factory SessionHistory.fromJson(Map<String, dynamic> json) {
    return SessionHistory(
      date: DateTime.parse(json['date']),
      wordsReviewed: json['wordsReviewed'],
      consonantsPracticed: json['consonantsPracticed'],
      timeSpent: Duration(seconds: json['timeSpentSeconds']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date.toIso8601String(),
      'wordsReviewed': wordsReviewed,
      'consonantsPracticed': consonantsPracticed,
      'timeSpentSeconds': timeSpent.inSeconds,
    };
  }
}