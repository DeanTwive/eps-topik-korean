import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/vocabulary.dart';

class AnimatedProgressBar extends StatefulWidget {
  final double value;
  final Color backgroundColor;
  final Color valueColor;

  const AnimatedProgressBar({
    super.key,
    required this.value,
    required this.backgroundColor,
    required this.valueColor,
  });

  @override
  State<AnimatedProgressBar> createState() => _AnimatedProgressBarState();
}

class _AnimatedProgressBarState extends State<AnimatedProgressBar>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: widget.value).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _controller.forward();
  }

  @override
  void didUpdateWidget(AnimatedProgressBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      _animation = Tween<double>(begin: _animation.value, end: widget.value).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
      );
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return LinearProgressIndicator(
          value: _animation.value,
          backgroundColor: widget.backgroundColor,
          valueColor: AlwaysStoppedAnimation<Color>(widget.valueColor),
        );
      },
    );
  }
}

class AnimatedQuizButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color foregroundColor;
  final Widget child;

  const AnimatedQuizButton({
    super.key,
    required this.onPressed,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.child,
  });

  @override
  State<AnimatedQuizButton> createState() => _AnimatedQuizButtonState();
}

class _AnimatedQuizButtonState extends State<AnimatedQuizButton>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    _controller.forward();
    HapticFeedback.lightImpact();
  }

  void _onTapUp(TapUpDetails details) {
    _controller.reverse();
  }

  void _onTapCancel() {
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      onTap: widget.onPressed,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: ElevatedButton(
              onPressed: null, // Handled by GestureDetector
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.backgroundColor,
                foregroundColor: widget.foregroundColor,
                padding: const EdgeInsets.all(16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: widget.child,
            ),
          );
        },
      ),
    );
  }
}

class QuizWidget extends StatefulWidget {
  final List<Vocabulary> questions;
  final Function(int, bool) onAnswerSelected;
  final VoidCallback onComplete;

  const QuizWidget({
    super.key,
    required this.questions,
    required this.onAnswerSelected,
    required this.onComplete,
  });

  @override
  State<QuizWidget> createState() => _QuizWidgetState();
}

class _QuizWidgetState extends State<QuizWidget> {
  int _currentQuestionIndex = 0;
  int _correctAnswers = 0;
  bool _answered = false;

  void _selectAnswer(bool isCorrect) {
    if (_answered) return;
    HapticFeedback.lightImpact();
    setState(() {
      _answered = true;
      if (isCorrect) _correctAnswers++;
    });
    widget.onAnswerSelected(_currentQuestionIndex, isCorrect);
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < widget.questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _answered = false;
      });
    } else {
      widget.onComplete();
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.questions[_currentQuestionIndex];
    final options = _generateOptions(question);

    return Column(
      children: [
        AnimatedProgressBar(
          value: (_currentQuestionIndex + 1) / widget.questions.length,
          backgroundColor: Colors.grey[300]!,
          valueColor: Colors.blue,
        ),
        const SizedBox(height: 16),
        Text(
          'Question ${_currentQuestionIndex + 1} of ${widget.questions.length}',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),
        Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Text(
                  question.koreanWord,
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  question.pronunciationGuide,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                const Text(
                  'Select the correct translation:',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        Expanded(
          child: ListView.builder(
            itemCount: options.length,
            itemBuilder: (context, index) {
              final option = options[index];
              final isCorrect = option == question.englishTranslation;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: AnimatedQuizButton(
                  onPressed: _answered ? null : () => _selectAnswer(isCorrect),
                  backgroundColor: _answered
                      ? (isCorrect ? Colors.green : Colors.red)
                      : Colors.white,
                  foregroundColor: _answered ? Colors.white : Colors.black,
                  child: Text(
                    option,
                    style: const TextStyle(fontSize: 18),
                    textAlign: TextAlign.center,
                  ),
                ),
              );
            },
          ),
        ),
        if (_answered)
          Padding(
            padding: const EdgeInsets.all(16),
            child: AnimatedQuizButton(
              onPressed: _nextQuestion,
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              child: Text(
                _currentQuestionIndex < widget.questions.length - 1
                    ? 'Next Question'
                    : 'Finish Quiz',
              ),
            ),
          ),
        Text(
          'Correct: $_correctAnswers / ${_currentQuestionIndex + 1}',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  List<String> _generateOptions(Vocabulary correct) {
    // For simplicity, generate dummy options. In a real app, you'd fetch from a larger pool.
    final options = [correct.englishTranslation];
    final dummyOptions = [
      'Hello',
      'Goodbye',
      'Thank you',
      'Please',
      'Water',
      'Food',
      'House',
      'Car',
      'Book',
      'School',
    ];
    dummyOptions.shuffle();
    for (final option in dummyOptions) {
      if (options.length >= 4) break;
      if (!options.contains(option)) options.add(option);
    }
    options.shuffle();
    return options;
  }
}