class QuestionAnswer {
  final String question;
  final String answer;

  QuestionAnswer({
    required this.question,
    required this.answer,
  });
    Map<String, dynamic> toJson() => {
          'question': question,
          'answer': answer,
        };
}
