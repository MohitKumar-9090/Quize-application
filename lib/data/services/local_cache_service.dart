import '../../models/question.dart';

class LocalCacheService {
  final Map<String, List<Question>> _cache = {};

  void cacheQuestions(String categoryId, List<Question> questions) {
    _cache[categoryId] = List.unmodifiable(questions);
  }

  List<Question> getCachedQuestions(String categoryId) {
    return _cache[categoryId] ?? const [];
  }

  bool hasOfflinePack(String categoryId) {
    return _cache.containsKey(categoryId);
  }
}
