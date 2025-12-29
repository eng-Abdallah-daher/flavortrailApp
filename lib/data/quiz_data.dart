/// بيانات الأسئلة للاختبار
class QuizQuestion {
  final String id;
  final String question;
  final String imageUrl;
  final List<String> options; // 4 خيارات
  final int correctAnswerIndex; // فهرس الإجابة الصحيحة (0-3)

  const QuizQuestion({
    required this.id,
    required this.question,
    required this.imageUrl,
    required this.options,
    required this.correctAnswerIndex,
  });
}

class QuizData {
  /// جميع الأسئلة المتاحة
  static List<QuizQuestion> get allQuestions => [
        // أسئلة عن الحلويات
        QuizQuestion(
          id: '1',
          question: 'ما الشيء في الصورة؟',
          imageUrl: 'https://image2url.com/images/1766335020746-aa232cf5-9adc-4f19-8a62-3fc7ba8c24f7.jpeg',
          options: [
            'كنافة ناعمة',
            'كنافة خشنة',
            'قرص الثوم',
            'فلافل',
          ],
          correctAnswerIndex: 2,
        ),
        QuizQuestion(
          id: '2',
          question: 'ما الشيء في الصورة؟',
          imageUrl: 'https://image2url.com/images/1766330945137-250a6b30-a595-41a8-b34c-878403e90a7d.jpeg',
          options: [
            'كنافة خشنة',
            'كنافة ناعمة',
            'الثوم',
            'حمص',
          ],
          correctAnswerIndex: 2,
        ),
        QuizQuestion(
          id: '3',
          question: 'ما الشيء في الصورة؟',
          imageUrl: 'https://image2url.com/images/1766330974527-5339f7b2-6536-4e99-938c-e51559ceb5a5.jpeg',
          options: [
            'عجينة فلافل',
            'عجينة كبة',
            'عجينة قرص الثوم',
            'عجينة معجنات',
          ],
          correctAnswerIndex: 3,
        ),
        QuizQuestion(
          id: '4',
          question: 'ما الشيء في الصورة؟',
          imageUrl: 'https://image2url.com/images/1766331054981-769b307d-facf-43df-9e64-45b2e2b16727.jpeg',
          options: [
            'فستق',
            'أرز',
            'ثوم',
            'حمص',
          ],
          correctAnswerIndex: 0,
        ),

        // أسئلة عن الأطباق الرئيسية
        QuizQuestion(
          id: '5',
          question: 'ما الشيء في الصورة؟',
          imageUrl: 'https://image2url.com/images/1766331130112-c0c81f9c-fcd8-4e0b-b2ed-599e12a86e54.jpeg',
          options: [
            'عجينة كبة',
            'عجينة كنافة خشنة',
            'عجينة قرص الثوم',
            'عجينة معجنات',
          ],
          correctAnswerIndex: 1,
        ),
        QuizQuestion(
          id: '6',
          question: 'ما الشيء في الصورة؟',
          imageUrl: 'https://image2url.com/images/1766331242133-b103ed14-9dbc-4380-b584-96cb65bc3ef0.jpeg \ز',
          options: [
            'فستق',
            'جبنة',
            'عجينة',
            'ثوم',
          ],
          correctAnswerIndex: 1,
        ),
        QuizQuestion(
          id: '7',
          question: 'ما الشيء في الصورة؟',
          imageUrl: 'https://image2url.com/images/1766331318270-7917e437-3903-43a5-94df-cad512c22d7a.jpeg',
          options: [
            'حمص',
            'جبنة',
            'فستق',
            'قوم',
          ],
          correctAnswerIndex: 0,
        ),
        QuizQuestion(
          id: '8',
          question: 'ما الشيء في الصورة؟',
          imageUrl: 'https://image2url.com/images/1766331466731-744c6c44-695b-4fbb-a766-04b91d5e1808.jpeg',
          options: [
            'حمص',
            'فستق',
            'عجينة',
            'بقدونس',
          ],
          correctAnswerIndex: 3,
        ),

        // أسئلة عن الحلويات الشرقية
        QuizQuestion(
          id: '9',
          question: 'ما الشيء في الصورة؟',
          imageUrl: 'https://image2url.com/images/1766331607246-6cc63548-3cb6-4505-a56e-f04909c14b02.jpeg',
          options: [
            'اداة فلافل',
            'اداة كناقة',
            'اداة كبة',
            'اداة عجين',
          ],
          correctAnswerIndex: 0,
        ),
        QuizQuestion(
          id: '10',
          question: 'ما الشيء في الصورة؟',
          imageUrl: 'https://image2url.com/images/1766331671207-10e5df61-43f1-499e-9dcb-dc41b86873fe.jpeg',
          options: [
            'خبز',
            'مناقيش',
            'كنافة',
            'فلافل',
          ],
          correctAnswerIndex: 0,
        ),
        QuizQuestion(
          id: '11',
          question: 'ما الشيء في الصورة؟',
          imageUrl: 'https://image2url.com/images/1766331713794-c000b37f-b84f-4ef1-b5f6-361213d5446b.jpeg',
          options: [
            'اداة',
            'عجانة',
            'مقلاة',
            'فرن',
          ],
          correctAnswerIndex: 3,
        ),
        QuizQuestion(
          id: '12',
          question: 'ما الشيء في الصورة؟',
          imageUrl: 'https://image2url.com/images/1766331785084-81a646f5-8e66-42cd-b04d-f913df065849.jpeg',
          options: [
            'جبنة',
            'لحم',
            'فستق',
            'حمص',
          ],
          correctAnswerIndex: 1,
        ),

        // أسئلة عن المشروبات
        QuizQuestion(
          id: '13',
          question: 'ما الشيء في الصورة؟',
          imageUrl: 'https://image2url.com/images/1766331877167-9196e97f-db51-412c-bdb5-12a601348df0.jpeg',
          options: [
            'حلوى الزلابية',
            'حلاوة طحينية',
            'خبز',
            'زيت',
          ],
          correctAnswerIndex: 0,
        ),
        QuizQuestion(
          id: '14',
          question: 'ما الشيء في الصورة؟',
          imageUrl: 'https://image2url.com/images/1766332621115-da826dd8-ace3-4f88-8b12-2c48fef2d435.jpeg',
          options: [
            'لوز',
            'فستق',
            'جوز',
            'صنوبر',
          ],
          correctAnswerIndex: 2,
        ),

     

      ];

  /// الحصول على أسئلة عشوائية (10 أسئلة بدون تكرار)
  static List<QuizQuestion> getRandomQuestions({int count = 10}) {
    final questions = List<QuizQuestion>.from(allQuestions);
    questions.shuffle(); // خلط الأسئلة عشوائياً
    
    // إرجاع العدد المطلوب (أو كل الأسئلة إذا كانت أقل)
    if (questions.length <= count) {
      return questions;
    }
    
    return questions.take(count).toList();
  }

  /// الحصول على سؤال بالمعرف
  static QuizQuestion? getQuestionById(String id) {
    try {
      return allQuestions.firstWhere((q) => q.id == id);
    } catch (e) {
      return null;
    }
  }
}

