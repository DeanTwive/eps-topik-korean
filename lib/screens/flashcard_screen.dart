import 'package:flutter/material.dart';
import '../models/vocabulary.dart';
import '../models/category.dart';
import '../models/enums.dart';
import '../models/alphabet_item.dart';
import '../widgets/flashcard_widget.dart';
import '../widgets/category_selector.dart';

class FlashcardScreen extends StatefulWidget {
  final List<Vocabulary> vocabularies;
  final List<AlphabetItem> alphabetItems;
  final List<Category> categories;
  final Function(Vocabulary) onVocabularyUpdated;
  final Function(AlphabetItem)? onAlphabetItemUpdated;
  final VoidCallback? onConfetti;

  const FlashcardScreen({
    super.key,
    required this.vocabularies,
    required this.alphabetItems,
    required this.categories,
    required this.onVocabularyUpdated,
    this.onAlphabetItemUpdated,
    this.onConfetti,
  });

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  int _currentIndex = 0;
  String? _selectedCategoryId;
  late List<Vocabulary> _filteredVocabularies;
  late List<AlphabetItem> _filteredAlphabetItems;
  bool _isAlphabetMode = false;
  bool _isRandomMode = false;
  bool _showEnglish = false;
  bool _showSyllabication = false;
  late List<int> _randomOrder;

  @override
  void initState() {
    super.initState();
    _filteredVocabularies = widget.vocabularies;
    _filteredAlphabetItems = widget.alphabetItems;
    _randomOrder = List.generate(_filteredVocabularies.length, (index) => index);
  }

  @override
  void didUpdateWidget(FlashcardScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    _updateFilteredItems();
  }

  void _updateFilteredItems() {
    if (_isAlphabetMode) {
      _filteredAlphabetItems = widget.alphabetItems;
    } else {
      if (_selectedCategoryId == null) {
        _filteredVocabularies = widget.vocabularies;
      } else {
        _filteredVocabularies = widget.vocabularies
            .where((vocab) => vocab.category == _selectedCategoryId)
            .toList();
      }
    }
    _randomOrder = List.generate(_filteredVocabularies.length, (index) => index);
    if (_isRandomMode && !_isAlphabetMode) {
      _randomOrder.shuffle();
    }
    if (_currentIndex >= (_isAlphabetMode ? _filteredAlphabetItems.length : _filteredVocabularies.length)) {
      _currentIndex = 0;
    }
  }

  void _onCategorySelected(String? categoryId) {
    setState(() {
      _selectedCategoryId = categoryId;
      _isAlphabetMode = categoryId == 'alphabet';
      _currentIndex = 0;
      _updateFilteredItems();
    });
  }

  void _toggleRandomMode(bool value) {
    setState(() {
      _isRandomMode = value;
      _currentIndex = 0;
      _updateFilteredItems();
    });
  }

  void _showSettingsDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Flashcard Settings'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CheckboxListTile(
                    title: const Text('Random Order'),
                    value: _isRandomMode,
                    onChanged: (bool? value) {
                      setState(() {
                        _isRandomMode = value ?? false;
                      });
                      this.setState(() {
                        _isRandomMode = value ?? false;
                        _currentIndex = 0;
                        _updateFilteredItems();
                      });
                    },
                  ),
                  CheckboxListTile(
                    title: const Text('Show English Translation'),
                    value: _showEnglish,
                    onChanged: (bool? value) {
                      setState(() {
                        _showEnglish = value ?? false;
                      });
                      this.setState(() {
                        _showEnglish = value ?? false;
                      });
                    },
                  ),
                  CheckboxListTile(
                    title: const Text('Show Romanization'),
                    value: _showSyllabication,
                    onChanged: (bool? value) {
                      setState(() {
                        _showSyllabication = value ?? false;
                      });
                      this.setState(() {
                        _showSyllabication = value ?? false;
                      });
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Close'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _onFlip() {
    if (_isAlphabetMode) {
      // Update learning status for alphabet item
      final alphabetItem = _filteredAlphabetItems[_currentIndex];
      if (alphabetItem.learningStatus == LearningStatus.notStarted) {
        final updatedItem = AlphabetItem(
          koreanLetter: alphabetItem.koreanLetter,
          romanLetter: alphabetItem.romanLetter,
          tagalogSyllabication: alphabetItem.tagalogSyllabication,
          learningStatus: LearningStatus.learning,
        );
        widget.onAlphabetItemUpdated?.call(updatedItem);
      }
    } else {
      // Update learning status when card is flipped (revealed)
      final vocab = _filteredVocabularies[_getCurrentItemIndex()];
      if (vocab.learningStatus == LearningStatus.notStarted) {
        final updatedVocab = Vocabulary(
          koreanWord: vocab.koreanWord,
          englishTranslation: vocab.englishTranslation,
          pronunciationGuide: vocab.pronunciationGuide,
          category: vocab.category,
          difficultyLevel: vocab.difficultyLevel,
          learningStatus: LearningStatus.learning,
          timesReviewed: vocab.timesReviewed + 1,
          lastReviewed: DateTime.now(),
        );
        widget.onVocabularyUpdated(updatedVocab);
      }
    }
  }

  void _onNext() {
    setState(() {
      final totalItems = _isAlphabetMode ? _filteredAlphabetItems.length : _filteredVocabularies.length;
      if (_currentIndex < totalItems - 1) {
        _currentIndex++;
      } else {
        _currentIndex = 0;
      }
    });
  }

  int _getCurrentItemIndex() {
    if (_isAlphabetMode || !_isRandomMode) {
      return _currentIndex;
    }
    return _randomOrder[_currentIndex];
  }

  void _onPrevious() {
    setState(() {
      final totalItems = _isAlphabetMode ? _filteredAlphabetItems.length : _filteredVocabularies.length;
      if (_currentIndex > 0) {
        _currentIndex--;
      } else {
        _currentIndex = totalItems - 1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Flashcards',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 24,
          ),
        ),
        backgroundColor: Colors.blue.shade600,
        elevation: 0,
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.blue.shade50,
              Colors.white,
            ],
          ),
        ),
        child: (_isAlphabetMode ? _filteredAlphabetItems.isEmpty : _filteredVocabularies.isEmpty)
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.library_books_outlined,
                      size: 80,
                      color: Colors.blue.shade200,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No items available for the selected category.',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.blue.shade600,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              )
            : SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Column(
                    children: [
                      // Category Selector (moved to top)
                      Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: CategorySelector(
                          categories: widget.categories,
                          selectedCategoryId: _selectedCategoryId,
                          onCategorySelected: _onCategorySelected,
                        ),
                      ),
  
                      // Progress and Random Mode in same row with equal height
                      Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          children: [
                            // Progress Indicator
                            Expanded(
                              flex: 1,
                              child: Container(
                                height: 50, // Fixed height for consistency
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.blue.shade100.withOpacity(0.3),
                                      blurRadius: 8,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.bookmark_border,
                                      color: Colors.blue.shade600,
                                      size: 18,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      '${_currentIndex + 1} / ${(_isAlphabetMode ? _filteredAlphabetItems.length : _filteredVocabularies.length)}',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.blue.shade600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
  
                            // Settings Button (only for vocabulary)
                            if (!_isAlphabetMode) ...[
                              const SizedBox(width: 12),
                              Expanded(
                                flex: 1,
                                child: Container(
                                  height: 50, // Fixed height for consistency
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.blue.shade100.withOpacity(0.3),
                                        blurRadius: 8,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: TextButton(
                                    onPressed: _showSettingsDialog,
                                    style: TextButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.settings,
                                          color: Colors.blue.shade600,
                                          size: 18,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          'Settings',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.blue.shade600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
  
                      // Flashcard Widget with swipe gestures
                      Expanded(
                        child: GestureDetector(
                          onHorizontalDragEnd: (details) {
                            if (details.primaryVelocity! > 0) {
                              // Swiped right - previous
                              _onPrevious();
                            } else if (details.primaryVelocity! < 0) {
                              // Swiped left - next
                              _onNext();
                            }
                          },
                          child: FlashcardWidget(
                            item: _isAlphabetMode ? _filteredAlphabetItems[_currentIndex] : _filteredVocabularies[_getCurrentItemIndex()],
                            onFlip: _onFlip,
                            onNext: _onNext,
                            onPrevious: _onPrevious,
                            showEnglish: _showEnglish,
                            showSyllabication: _showSyllabication,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}