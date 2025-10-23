import 'enums.dart';

class Vocabulary {
  final String koreanWord;
  final String englishTranslation;
  final String pronunciationGuide;
  final String category;
  final DifficultyLevel difficultyLevel;
  final LearningStatus learningStatus;
  final int timesReviewed;
  final DateTime? lastReviewed;

  Vocabulary({
    required this.koreanWord,
    required this.englishTranslation,
    required this.pronunciationGuide,
    required this.category,
    required this.difficultyLevel,
    this.learningStatus = LearningStatus.notStarted,
    this.timesReviewed = 0,
    this.lastReviewed,
  });

  factory Vocabulary.fromJson(Map<String, dynamic> json) {
    return Vocabulary(
      koreanWord: json['koreanWord'],
      englishTranslation: json['englishTranslation'],
      pronunciationGuide: json['pronunciationGuide'],
      category: json['category'],
      difficultyLevel: DifficultyLevel.values[json['difficultyLevel']],
      learningStatus: LearningStatus.values[json['learningStatus']],
      timesReviewed: json['timesReviewed'],
      lastReviewed: json['lastReviewed'] != null ? DateTime.parse(json['lastReviewed']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'koreanWord': koreanWord,
      'englishTranslation': englishTranslation,
      'pronunciationGuide': pronunciationGuide,
      'category': category,
      'difficultyLevel': difficultyLevel.index,
      'learningStatus': learningStatus.index,
      'timesReviewed': timesReviewed,
      'lastReviewed': lastReviewed?.toIso8601String(),
    };
  }
}