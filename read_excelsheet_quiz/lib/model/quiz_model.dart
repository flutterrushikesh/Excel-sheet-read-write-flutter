class QuizModel {
  final String id;
  final String title;

  QuizModel({required this.id, required this.title});

  factory QuizModel.fromFirestore(String id, Map<String, dynamic> data) {
    return QuizModel(id: id, title: data['title'] ?? '');
  }
}
