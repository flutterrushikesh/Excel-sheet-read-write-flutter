class QuizQuestionModel {
  final String question;
  final List<String> options;
  final int correctIndex;

  QuizQuestionModel({
    required this.question,
    required this.options,
    required this.correctIndex,
  });

  factory QuizQuestionModel.fromExcelRow(List row) {
    String v(int i) => row.length > i && row[i]?.value != null
        ? row[i]!.value.toString().trim()
        : '';

    return QuizQuestionModel(
      question: v(0),
      options: [v(1), v(2), v(3), v(4)],
      correctIndex: int.tryParse(v(5)) ?? 0,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      "question": question,
      "options": options,
      "correctIndex": correctIndex,
    };
  }
}
