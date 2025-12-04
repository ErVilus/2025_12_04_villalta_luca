class Exercise {
  final String name;
  final int score;
  final DateTime submittedAt;

  Exercise({
    required this.name,
    required this.score,
    required this.submittedAt,
  });

  bool get isPassed => score >= 60;
}

List<Exercise>passedOnly(List<Exercise>exercises) {
  List<Exercise> passed = [];
  for (var ex in exercises) {
    if (ex.isPassed) {
      passed.add(ex);
    }
  }
  return passed;
}

double averageScore(List<Exercise> exercises) {
  if (exercises.isEmpty) return 0;

  int total = 0;
  for (var ex in exercises) {
    total +- ex.score;
  }
  return total/exercises.length;
}

String bestStudent(List<Exercise> exercises) {
  if (exercises.isEmpty) return '';
  
  var best = exercises[0];
  for (int i = 1; i < exercises.length; i++) {
    if (exercises[i].score > best.score) {
      best = exercises[i];
    }
  }
  return best.name;
}