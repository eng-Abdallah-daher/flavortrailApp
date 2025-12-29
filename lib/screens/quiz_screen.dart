import 'package:flutter/material.dart';
import '../data/quiz_data.dart';

/// شاشة الاختبار
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<QuizQuestion>? _questions;
  int _currentQuestionIndex = 0;
  int? _selectedAnswerIndex;
  int _correctAnswers = 0;
  bool _showResult = false;
  bool _hasAnswered = false;

  /// بدء الاختبار
  void _startQuiz() {
    setState(() {
      _questions = QuizData.getRandomQuestions(count: 10);
      _currentQuestionIndex = 0;
      _selectedAnswerIndex = null;
      _correctAnswers = 0;
      _showResult = false;
      _hasAnswered = false;
    });
  }

  /// اختيار إجابة
  void _selectAnswer(int index) {
    if (_hasAnswered) return;

    setState(() {
      _selectedAnswerIndex = index;
      _hasAnswered = true;

      final currentQuestion = _questions![_currentQuestionIndex];
      if (index == currentQuestion.correctAnswerIndex) {
        _correctAnswers++;
      }
    });

    // الانتقال للسؤال التالي بعد ثانيتين
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        _nextQuestion();
      }
    });
  }

  /// الانتقال للسؤال التالي
  void _nextQuestion() {
    if (_currentQuestionIndex < _questions!.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _selectedAnswerIndex = null;
        _hasAnswered = false;
      });
    } else {
      // انتهى الاختبار
      setState(() {
        _showResult = true;
      });
    }
  }

  /// إعادة الاختبار
  void _restartQuiz() {
    _startQuiz();
  }

  @override
  Widget build(BuildContext context) {
    // شاشة البداية
    if (_questions == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('اختبار الطعام'),
          centerTitle: true,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.quiz,
                  size: 100,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 32),
                const Text(
                  'اختبار الطعام',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                  textDirection: TextDirection.rtl,
                ),
                const SizedBox(height: 16),
                const Text(
                  'اختبر معلوماتك عن الطعام الفلسطيني!\nستظهر لك 10 أسئلة عشوائية مع الصور',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey,
                  ),
                  textDirection: TextDirection.rtl,
                ),
                const SizedBox(height: 48),
                ElevatedButton(
                  onPressed: _startQuiz,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 48,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'ابدأ الاختبار',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // شاشة النتيجة
    if (_showResult) {
      final score = (_correctAnswers / _questions!.length * 100).round();
      return Scaffold(
        appBar: AppBar(
          title: const Text('نتيجة الاختبار'),
          centerTitle: true,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  score >= 70 ? Icons.celebration : Icons.sentiment_dissatisfied,
                  size: 100,
                  color: score >= 70 ? Colors.green : Colors.orange,
                ),
                const SizedBox(height: 32),
                Text(
                  'نتيجتك: $score%',
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                  ),
                  textDirection: TextDirection.rtl,
                ),
                const SizedBox(height: 16),
                Text(
                  'الإجابات الصحيحة: $_correctAnswers من ${_questions!.length}',
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.grey,
                  ),
                  textDirection: TextDirection.rtl,
                ),
                const SizedBox(height: 32),
                Text(
                  score >= 90
                      ? 'ممتاز! 👏'
                      : score >= 70
                          ? 'جيد جداً! 👍'
                          : score >= 50
                              ? 'ليس سيئاً! 🤔'
                              : 'حاول مرة أخرى! 💪',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textDirection: TextDirection.rtl,
                ),
                const SizedBox(height: 48),
                ElevatedButton(
                  onPressed: _restartQuiz,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 48,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'اختبار جديد',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // شاشة السؤال
    final currentQuestion = _questions![_currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'سؤال ${_currentQuestionIndex + 1} من ${_questions!.length}',
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // شريط التقدم
            LinearProgressIndicator(
              value: (_currentQuestionIndex + 1) / _questions!.length,
              backgroundColor: Colors.grey[300],
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
            ),
            const SizedBox(height: 24),

            // الصورة
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Image.network(
                    currentQuestion.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[300],
                        child: const Center(
                          child: Icon(
                            Icons.image_not_supported,
                            size: 64,
                            color: Colors.grey,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // السؤال
            Text(
              currentQuestion.question,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 24),

            // الخيارات
            ...currentQuestion.options.asMap().entries.map((entry) {
              final index = entry.key;
              final option = entry.value;
              final isSelected = _selectedAnswerIndex == index;
              final isCorrectAnswer = index == currentQuestion.correctAnswerIndex;

              Color? buttonColor;
              IconData? icon;
              if (_hasAnswered) {
                if (isCorrectAnswer) {
                  buttonColor = Colors.green;
                  icon = Icons.check_circle;
                } else if (isSelected && !isCorrectAnswer) {
                  buttonColor = Colors.red;
                  icon = Icons.cancel;
                }
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: ElevatedButton(
                  onPressed: () => _selectAnswer(index),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: buttonColor ?? null,
                    padding: const EdgeInsets.all(20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (_hasAnswered && (isSelected || isCorrectAnswer))
                        Icon(
                          icon,
                          color: Colors.white,
                        ),
                      Expanded(
                        child: Text(
                          option,
                          style: TextStyle(
                            fontSize: 18,
                            color: buttonColor != null
                                ? Colors.white
                                : null,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                          textAlign: TextAlign.center,
                          textDirection: TextDirection.rtl,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}

