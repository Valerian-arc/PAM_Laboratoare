import '../entities/home_feed.dart';
import '../repositories/learning_repository.dart';

/// Use case: load the data for the Home page.
class GetHomeFeed {
  final LearningRepository _repository;

  const GetHomeFeed(this._repository);

  Future<HomeFeed> call() => _repository.getHomeFeed();
}
