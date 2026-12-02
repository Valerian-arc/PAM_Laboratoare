import 'package:http/http.dart' as http;

import '../../data/datasources/learning_remote_data_source.dart';
import '../../data/repositories/learning_repository_impl.dart';
import '../../domain/repositories/learning_repository.dart';
import '../../domain/usecases/enroll_in_course.dart';
import '../../domain/usecases/get_course_details.dart';
import '../../domain/usecases/get_home_feed.dart';
import '../network/api_client.dart';

/// Manual dependency injection: builds the object graph once, from the
/// outermost layer (HTTP client) to the use cases the UI needs.
///
/// http.Client -> ApiClient -> RemoteDataSource -> RepositoryImpl -> UseCases
class AppDependencies {
  final LearningRepository repository;
  final GetHomeFeed getHomeFeed;
  final GetCourseDetails getCourseDetails;
  final EnrollInCourse enrollInCourse;

  AppDependencies._(this.repository)
    : getHomeFeed = GetHomeFeed(repository),
      getCourseDetails = GetCourseDetails(repository),
      enrollInCourse = EnrollInCourse(repository);

  /// Production wiring, talking to the real REST API.
  factory AppDependencies({http.Client? httpClient}) {
    final api = ApiClient(client: httpClient);
    final remote = LearningRemoteDataSourceImpl(api);
    return AppDependencies._(LearningRepositoryImpl(remote));
  }

  /// Wiring around an existing repository (used by tests).
  factory AppDependencies.withRepository(LearningRepository repository) =>
      AppDependencies._(repository);
}
