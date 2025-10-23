import 'enums.dart';

class AlphabetItem {
  final String koreanLetter;
  final String romanLetter;
  final String tagalogSyllabication;
  final LearningStatus learningStatus;

  AlphabetItem({
    required this.koreanLetter,
    required this.romanLetter,
    required this.tagalogSyllabication,
    this.learningStatus = LearningStatus.notStarted,
  });

  factory AlphabetItem.fromJson(Map<String, dynamic> json) {
    return AlphabetItem(
      koreanLetter: json['koreanLetter'],
      romanLetter: json['romanLetter'],
      tagalogSyllabication: json['tagalogSyllabication'],
      learningStatus: LearningStatus.values[json['learningStatus']],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'koreanLetter': koreanLetter,
      'romanLetter': romanLetter,
      'tagalogSyllabication': tagalogSyllabication,
      'learningStatus': learningStatus.index,
    };
  }
}