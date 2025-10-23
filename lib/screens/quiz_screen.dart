import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/vocabulary.dart';
import '../models/category.dart';
import '../models/user_progress.dart';
import '../models/enums.dart';
import '../widgets/quiz_widget.dart';
import '../widgets/category_selector.dart';

class QuizScreen extends StatefulWidget {
  final List<Vocabulary> vocabularies;
  final List<Category> categories;
  final UserProgress userProgress;
  final Function(Vocabulary) onVocabularyUpdated;
  final Function(UserProgress) onProgressUpdated;
  final VoidCallback? onConfetti;

  const QuizScreen({
    super.key,
    required this.vocabularies,
    required this.categories,
    required this.userProgress,
    required this.onVocabularyUpdated,
    required this.onProgressUpdated,
    this.onConfetti,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  String? _selectedCategoryId;
  late List<Vocabulary> _quizQuestions;
  bool _quizStarted = false;
  int _correctAnswers = 0;

  @override
  void initState() {
    super.initState();
    _generateQuizQuestions();
  }

  void _generateQuizQuestions() {
    List<Vocabulary> filteredVocabularies;
    if (_selectedCategoryId == null) {
      filteredVocabularies = widget.vocabularies;
    } else {
      filteredVocabularies = widget.vocabularies
          .where((vocab) => vocab.category == _selectedCategoryId)
          .toList();
    }
    // For simplicity, take first 10 questions or all if less
    _quizQuestions = filteredVocabularies.take(10).toList();
  }

  void _onCategorySelected(String? categoryId) {
    setState(() {
      _selectedCategoryId = categoryId;
      _generateQuizQuestions();
      _quizStarted = false;
      _correctAnswers = 0;
    });
  }

  void _startQuiz() {
    setState(() {
      _quizStarted = true;
      _correctAnswers = 0;
    });
  }

  void _onAnswerSelected(int questionIndex, bool isCorrect) {
    final vocab = _quizQuestions[questionIndex];
    final updatedVocab = Vocabulary(
      koreanWord: vocab.koreanWord,
      englishTranslation: vocab.englishTranslation,
      pronunciationGuide: vocab.pronunciationGuide,
      category: vocab.category,
      difficultyLevel: vocab.difficultyLevel,
      learningStatus: isCorrect
          ? (vocab.learningStatus == LearningStatus.mastered
              ? LearningStatus.mastered
              : LearningStatus.learning)
          : LearningStatus.learning,
      timesReviewed: vocab.timesReviewed + 1,
      lastReviewed: DateTime.now(),
    );
    widget.onVocabularyUpdated(updatedVocab);
    if (isCorrect) _correctAnswers++;
  }

  void _onQuizComplete() {
    final session = SessionHistory(
      date: DateTime.now(),
      wordsReviewed: _quizQuestions.length,
      consonantsPracticed: 0, // Assuming no consonants in quiz
      timeSpent: const Duration(minutes: 5), // Placeholder
    );
    final updatedProgress = UserProgress(
      totalWordsLearned: widget.userProgress.totalWordsLearned + _correctAnswers,
      totalConsonantsMastered: widget.userProgress.totalConsonantsMastered,
      currentStreak: widget.userProgress.currentStreak + (_correctAnswers > 5 ? 1 : 0),
      longestStreak: widget.userProgress.longestStreak,
      achievements: widget.userProgress.achievements,
      sessionHistory: [...widget.userProgress.sessionHistory, session],
    );
    widget.onProgressUpdated(updatedProgress);

    // Trigger confetti for good performance
    if (_correctAnswers >= _quizQuestions.length * 0.7) {
      widget.onConfetti?.call();
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Quiz Complete!'),
        content: Text(
          'You got $_correctAnswers out of ${_quizQuestions.length} correct.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              setState(() {
                _quizStarted = false;
              });
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Vocabulary Quiz',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 24,
          ),
        ),
        backgroundColor: Colors.green.shade600,
        elevation: 0,
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.green.shade50,
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              children: [
                if (!_quizStarted) ...[
                  // Category Selector
                  Container(
                    margin: const EdgeInsets.only(bottom: 24),
                    child: CategorySelector(
                      categories: widget.categories,
                      selectedCategoryId: _selectedCategoryId,
                      onCategorySelected: _onCategorySelected,
                    ),
                  ),

                  // Quiz Info Card
                  Container(
                    margin: const EdgeInsets.only(bottom: 24),
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.green.shade100.withOpacity(0.3),
                          blurRadius: 15,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.quiz,
                          size: 60,
                          color: Colors.green.shade600,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Ready to test your knowledge?',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                            color: Colors.green.shade600,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${_quizQuestions.length} questions await!',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.green.shade500,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),

                  // Start Quiz Button
                  Container(
                    width: double.infinity,
                    height: 60,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.green.shade500,
                          Colors.green.shade600,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.green.shade300.withOpacity(0.4),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: _quizQuestions.isNotEmpty ? _startQuiz : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.play_arrow,
                            color: Colors.white,
                            size: 24,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Start Quiz',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ] else ...[
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(top: 16),
                      child: QuizWidget(
                        questions: _quizQuestions,
                        onAnswerSelected: _onAnswerSelected,
                        onComplete: _onQuizComplete,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}