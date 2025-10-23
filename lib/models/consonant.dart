import 'enums.dart';

class Consonant {
  final String character;
  final String name;
  final String pronunciationAudioPath;
  final List<String> exampleWords;
  final LearningStatus learningStatus;
  final int timesPracticed;
  final DateTime? lastPracticed;

  Consonant({
    required this.character,
    required this.name,
    required this.pronunciationAudioPath,
    required this.exampleWords,
    this.learningStatus = LearningStatus.notStarted,
    this.timesPracticed = 0,
    this.lastPracticed,
  });

  factory Consonant.fromJson(Map<String, dynamic> json) {
    return Consonant(
      character: json['character'],
      name: json['name'],
      pronunciationAudioPath: json['pronunciationAudioPath'],
      exampleWords: List<String>.from(json['exampleWords']),
      learningStatus: LearningStatus.values[json['learningStatus']],
      timesPracticed: json['timesPracticed'],
      lastPracticed: json['lastPracticed'] != null ? DateTime.parse(json['lastPracticed']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'character': character,
      'name': name,
      'pronunciationAudioPath': pronunciationAudioPath,
      'exampleWords': exampleWords,
      'learningStatus': learningStatus.index,
      'timesPracticed': timesPracticed,
      'lastPracticed': lastPracticed?.toIso8601String(),
    };
  }
}