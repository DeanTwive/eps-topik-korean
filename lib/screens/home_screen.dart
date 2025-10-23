import 'package:flutter/material.dart';
import '../models/vocabulary.dart';
import '../models/category.dart';
import '../models/user_progress.dart';
import '../models/consonant.dart';
import '../models/alphabet_item.dart';
import 'flashcard_screen.dart';
import 'quiz_screen.dart';
import 'vocabulary_dictionary_screen.dart';
import 'package:confetti/confetti.dart';

class HomeScreen extends StatefulWidget {
  final List<Vocabulary> vocabularies;
  final List<Category> categories;
  final List<Consonant> consonants;
  final List<AlphabetItem> alphabetItems;
  final UserProgress userProgress;
  final Function(Vocabulary) onVocabularyUpdated;
  final Function(Consonant) onConsonantUpdated;
  final Function(AlphabetItem) onAlphabetItemUpdated;
  final Function(UserProgress) onProgressUpdated;

  const HomeScreen({
    super.key,
    required this.vocabularies,
    required this.categories,
    required this.consonants,
    required this.alphabetItems,
    required this.userProgress,
    required this.onVocabularyUpdated,
    required this.onConsonantUpdated,
    required this.onAlphabetItemUpdated,
    required this.onProgressUpdated,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _showConfetti() {
    _confettiController.play();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      FlashcardScreen(
        vocabularies: widget.vocabularies,
        alphabetItems: widget.alphabetItems,
        categories: widget.categories,
        onVocabularyUpdated: widget.onVocabularyUpdated,
        onAlphabetItemUpdated: widget.onAlphabetItemUpdated,
        onConfetti: _showConfetti,
      ),
      QuizScreen(
        vocabularies: widget.vocabularies,
        categories: widget.categories,
        userProgress: widget.userProgress,
        onVocabularyUpdated: widget.onVocabularyUpdated,
        onProgressUpdated: widget.onProgressUpdated,
        onConfetti: _showConfetti,
      ),
      VocabularyDictionaryScreen(
        vocabularies: widget.vocabularies,
        userProgress: widget.userProgress,
        onVocabularyUpdated: widget.onVocabularyUpdated,
        onProgressUpdated: widget.onProgressUpdated,
        onConfetti: _showConfetti,
      ),
    ];

    return Scaffold(
      body: Stack(
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (Widget child, Animation<double> animation) {
              return SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(1.0, 0.0),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              );
            },
            child: screens[_selectedIndex],
          ),
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              colors: const [Colors.blue, Colors.green, Colors.pink, Colors.orange, Colors.purple],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.flip),
            label: 'Flashcards',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.quiz),
            label: 'Quiz',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.abc),
            label: 'Vocab',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}