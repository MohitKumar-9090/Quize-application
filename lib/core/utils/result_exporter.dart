import '../../models/performance_report.dart';

class ResultExporter {
  String createPdfSummary(PerformanceReport report) {
    return '''
SMART QUIZ MASTER RESULT
Quiz: ${report.quizTitle}
Score: ${report.correctAnswers}/${report.totalQuestions}
Accuracy: ${report.accuracy.toStringAsFixed(1)}%
Strong Topics: ${report.strongTopics.join(', ')}
Weak Topics: ${report.weakTopics.join(', ')}
''';
  }

  String createCertificateText(String learnerName, PerformanceReport report) {
    return 'Certificate awarded to $learnerName for completing ${report.quizTitle} with ${report.accuracy.toStringAsFixed(1)}% accuracy.';
  }
}
