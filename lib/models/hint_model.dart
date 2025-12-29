/// نموذج Hint الذي يظهر داخل الفيديو
class HintQaModel {
  final String question;
  final String answer;

  const HintQaModel({
    required this.question,
    required this.answer,
  });
}

class HintModel {
  final int startSecond; // ثانية البداية
  final int endSecond; // ثانية النهاية
  final double x; // الموضع الأفقي (نسبة مئوية 0-100)
  final double y; // الموضع العمودي (نسبة مئوية 0-100)
  final String hintText; // نص الـ Hint بالعربي
  final List<HintQaModel> qas; // أسئلة/أجوبة على شكل شات بوت صغير

  HintModel({
    required this.startSecond,
    required this.endSecond,
    required this.x,
    required this.y,
    required this.hintText,
    this.qas = const [],
  });

  factory HintModel.fromJson(Map<String, dynamic> json) {
    return HintModel(
      startSecond: json['startSecond'] as int,
      endSecond: json['endSecond'] as int,
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
      hintText: json['hintText'] as String,
      qas: (json['qas'] as List<dynamic>? ?? [])
          .map(
            (e) => HintQaModel(
              question: e['question'] as String,
              answer: e['answer'] as String,
            ),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'startSecond': startSecond,
      'endSecond': endSecond,
      'x': x,
      'y': y,
      'hintText': hintText,
      'qas': qas
          .map(
            (e) => {
              'question': e.question,
              'answer': e.answer,
            },
          )
          .toList(),
    };
  }
}

