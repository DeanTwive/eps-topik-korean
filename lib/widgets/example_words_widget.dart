import 'package:flutter/material.dart';
import 'staggered_animation.dart';

class ExampleWordsWidget extends StatelessWidget {
  final List<String> exampleWords;

  const ExampleWordsWidget({super.key, required this.exampleWords});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Example Words',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: StaggeredListView(
                children: exampleWords.map((word) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      word,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.black87,
                      ),
                    ),
                  );
                }).toList(),
                staggerDelay: const Duration(milliseconds: 100),
              ),
            ),
          ],
        ),
      ),
    );
  }
}