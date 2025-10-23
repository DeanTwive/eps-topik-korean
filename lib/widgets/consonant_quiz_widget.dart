import 'package:flutter/material.dart';
import '../models/consonant.dart';

class ConsonantQuizWidget extends StatefulWidget {
  final Consonant consonant;
  final Function(bool) onComplete;

  const ConsonantQuizWidget({
    super.key,
    required this.consonant,
    required this.onComplete,
  });

  @override
  State<ConsonantQuizWidget> createState() => _ConsonantQuizWidgetState();
}

class _ConsonantQuizWidgetState extends State<ConsonantQuizWidget> {
  List<String> _options = [];
  bool _answered = false;
  bool? _isCorrect;

  @override
  void initState() {
    super.initState();
    _generateOptions();
  }

  void _generateOptions() {
    // For simplicity, generate dummy consonant options
    final correct = widget.consonant.character;
    _options = [correct];
    final dummyConsonants = ['ㄱ', 'ㄷ', 'ㅂ', 'ㅅ', 'ㅈ', 'ㅊ', 'ㅋ', 'ㅌ', 'ㅍ', 'ㅎ'];
    dummyConsonants.shuffle();
    for (final consonant in dummyConsonants) {
      if (_options.length >= 4) break;
      if (!_options.contains(consonant)) _options.add(consonant);
    }
    _options.shuffle();
  }

  void _selectAnswer(String selected) {
    if (_answered) return;
    setState(() {
      _answered = true;
      _isCorrect = selected == widget.consonant.character;
    });
  }

  void _submitAnswer() {
    if (_isCorrect != null) {
      widget.onComplete(_isCorrect!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Which consonant matches this name?',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Text(
              widget.consonant.name,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: _options.length,
                itemBuilder: (context, index) {
                  final option = _options[index];
                  final isSelected = _answered && option == _options.firstWhere(
                    (o) => o == widget.consonant.character,
                    orElse: () => '',
                  );
                  final isCorrectOption = option == widget.consonant.character;

                  Color? backgroundColor;
                  if (_answered) {
                    if (isCorrectOption) {
                      backgroundColor = Colors.green;
                    } else if (isSelected && !_isCorrect!) {
                      backgroundColor = Colors.red;
                    } else {
                      backgroundColor = Colors.grey[300];
                    }
                  }

                  return GestureDetector(
                    onTap: _answered ? null : () => _selectAnswer(option),
                    child: Container(
                      decoration: BoxDecoration(
                        color: backgroundColor ?? Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.blue, width: 2),
                      ),
                      child: Center(
                        child: Text(
                          option,
                          style: TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: _answered ? Colors.white : Colors.blue,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            if (_answered)
              Padding(
                padding: const EdgeInsets.only(top: 24),
                child: ElevatedButton(
                  onPressed: _submitAnswer,
                  child: const Text('Continue'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}