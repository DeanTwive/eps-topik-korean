import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import '../models/vocabulary.dart';
import '../models/user_progress.dart';
import '../models/enums.dart';
import '../widgets/animated_progress_bar.dart';

class VocabularyDictionaryScreen extends StatefulWidget {
  final List<Vocabulary> vocabularies;
  final UserProgress userProgress;
  final Function(Vocabulary) onVocabularyUpdated;
  final Function(UserProgress) onProgressUpdated;
  final VoidCallback? onConfetti;

  const VocabularyDictionaryScreen({
    super.key,
    required this.vocabularies,
    required this.userProgress,
    required this.onVocabularyUpdated,
    required this.onProgressUpdated,
    this.onConfetti,
  });

  @override
  State<VocabularyDictionaryScreen> createState() => _VocabularyDictionaryScreenState();
}

class _VocabularyDictionaryScreenState extends State<VocabularyDictionaryScreen> {
  String _searchQuery = '';
  List<Vocabulary> _filteredVocabularies = [];

  @override
  void initState() {
    super.initState();
    _filteredVocabularies = widget.vocabularies;
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredVocabularies = widget.vocabularies;
      } else {
        _filteredVocabularies = widget.vocabularies.where((vocab) {
          return vocab.koreanWord.toLowerCase().contains(query.toLowerCase()) ||
                  vocab.pronunciationGuide.toLowerCase().contains(query.toLowerCase()) ||
                  vocab.englishTranslation.toLowerCase().contains(query.toLowerCase());
        }).toList();
      }
    });
  }


  List<String> _getSuggestions(String query) {
    if (query.isEmpty) return [];
    return widget.vocabularies
        .where((vocab) =>
            vocab.koreanWord.toLowerCase().contains(query.toLowerCase()) ||
            vocab.pronunciationGuide.toLowerCase().contains(query.toLowerCase()) ||
            vocab.englishTranslation.toLowerCase().contains(query.toLowerCase()))
        .map((vocab) => vocab.koreanWord)
        .toList();
  }

  Widget _buildResultsList() {
    final totalItems = _filteredVocabularies.length;

    if (totalItems == 0) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 80,
              color: Colors.purple.shade200,
            ),
            const SizedBox(height: 16),
            Text(
              'No vocabulary found',
              style: TextStyle(
                fontSize: 20,
                color: Colors.purple.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try searching for different words',
              style: TextStyle(
                fontSize: 16,
                color: Colors.purple.shade400,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: totalItems,
      itemBuilder: (context, index) {
        final vocab = _filteredVocabularies[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.purple.shade100.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.text_fields,
                      color: Colors.purple.shade600,
                      size: 24,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        vocab.koreanWord,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: Colors.purple.shade700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.purple.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    vocab.pronunciationGuide,
                    style: TextStyle(
                      fontSize: 16,
                      fontStyle: FontStyle.italic,
                      color: Colors.purple.shade600,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(
                      Icons.translate,
                      color: Colors.purple.shade400,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        vocab.englishTranslation,
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.purple.shade800,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.purple.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    vocab.category[0].toUpperCase() + vocab.category.substring(1),
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.purple.shade700,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Vocabulary Dictionary',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 24,
          ),
        ),
        backgroundColor: Colors.purple.shade600,
        elevation: 0,
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.purple.shade50,
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Search Bar
              Container(
                margin: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.purple.shade100.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TypeAheadField<String>(
                  builder: (context, controller, focusNode) {
                    return TextField(
                      controller: controller,
                      focusNode: focusNode,
                      decoration: InputDecoration(
                        hintText: 'Search vocabulary...',
                        hintStyle: TextStyle(color: Colors.purple.shade300),
                        prefixIcon: Icon(
                          Icons.search,
                          color: Colors.purple.shade400,
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 16,
                        ),
                      ),
                      style: TextStyle(
                        color: Colors.purple.shade700,
                        fontSize: 16,
                      ),
                      onChanged: _onSearchChanged,
                    );
                  },
                  suggestionsCallback: _getSuggestions,
                  itemBuilder: (context, suggestion) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.text_fields,
                            color: Colors.purple.shade400,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            suggestion,
                            style: TextStyle(
                              color: Colors.purple.shade700,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  onSelected: (suggestion) {
                    _onSearchChanged(suggestion);
                  },
                ),
              ),

              // Results List
              Expanded(
                child: _buildResultsList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}