import '../../core/network/api_client.dart';
import '../../core/network/api_config.dart';
import '../models/course_details_model.dart';
import '../models/home_feed_model.dart';

/// Talks to the REST API and returns raw models (DTOs).
///
/// Throws the exceptions from `core/error/exceptions.dart`.
abstract interface class LearningRemoteDataSource {
  Future<HomeFeedModel> fetchHomeFeed();

  Future<CourseDetailsModel> fetchCourseDetails();

  Future<void> enroll(String courseId);
}

class LearningRemoteDataSourceImpl implements LearningRemoteDataSource {
  final ApiClient _client;

  /// The v4 API has no enroll endpoint, so the request is simulated.
  final Duration enrollDelay;

  LearningRemoteDataSourceImpl(
    this._client, {
    this.enrollDelay = const Duration(milliseconds: 1200),
  });

  @override
  Future<HomeFeedModel> fetchHomeFeed() async {
    final json = await _client.getJson(ApiConfig.feed);
    return HomeFeedModel.fromJson(json);
  }

  @override
  Future<CourseDetailsModel> fetchCourseDetails() async {
    final json = await _client.getJson(ApiConfig.feedDetails);
    return CourseDetailsModel.fromJson(json);
  }

  @override
  Future<void> enroll(String courseId) => Future<void>.delayed(enrollDelay);
}
