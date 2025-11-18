class Question {
  final String question;
  final List<String> options;
  final String correctAnswer;

  Question({
    required this.question,
    required this.options,
    required this.correctAnswer,
  });

  factory Question.fromJson(Map<String, dynamic> json) {
    // Decode HTML entities in the question and answers
    String decodeHtml(String htmlString) {
      return htmlString
          .replaceAll('&quot;', '"')
          .replaceAll('&#039;', "'")
          .replaceAll('&amp;', '&')
          .replaceAll('&lt;', '<')
          .replaceAll('&gt;', '>')
          .replaceAll('&eacute;', 'é')
          .replaceAll('&ouml;', 'ö')
          .replaceAll('&uuml;', 'ü');
    }

    List<String> options = List<String>.from(json['incorrect_answers']
        .map((answer) => decodeHtml(answer.toString())));
    
    String correctAnswer = decodeHtml(json['correct_answer'].toString());
    String decodedQuestion = decodeHtml(json['question'].toString());
    
    options.add(correctAnswer);
    options.shuffle();

    return Question(
      question: decodedQuestion,
      options: options,
      correctAnswer: correctAnswer,
    );
  }
}