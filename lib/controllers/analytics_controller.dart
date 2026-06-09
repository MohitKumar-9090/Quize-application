import '../data/repositories/user_repository.dart';
import '../models/performance_report.dart';

class AnalyticsController {
  AnalyticsController(this._userRepository);

  final UserRepository _userRepository;

  PerformanceReport get latestReport => _userRepository.getReports().first;
  List<double> get improvementGraph => const [55, 61, 68, 72, 79, 84, 86];
}
