class Category {
  final String id;
  final String name;
  final String description;
  final String iconPath;
  final int totalWords;
  final int learnedWords;

  Category({
    required this.id,
    required this.name,
    required this.description,
    required this.iconPath,
    required this.totalWords,
    required this.learnedWords,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      iconPath: json['iconPath'],
      totalWords: json['totalWords'],
      learnedWords: json['learnedWords'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'iconPath': iconPath,
      'totalWords': totalWords,
      'learnedWords': learnedWords,
    };
  }

  double get progressPercentage {
    if (totalWords == 0) return 0.0;
    return (learnedWords / totalWords) * 100;
  }
}