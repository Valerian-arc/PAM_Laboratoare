import '../../core/error/exceptions.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/course_details.dart';
import '../../domain/entities/home_feed.dart';
import '../../domain/repositories/learning_repository.dart';
import '../datasources/learning_remote_data_source.dart';

/// Implementation of the domain contract.
///
/// 1. asks the remote data source for the data (models / DTOs),
/// 2. converts models into domain entities (`toEntity()`),
/// 3. converts low-level exceptions into `Failure`s for the UI.
class LearningRepositoryImpl implements LearningRepository {
  final LearningRemoteDataSource _remote;

  LearningRepositoryImpl(this._remote);

  @override
  Future<HomeFeed> getHomeFeed() =>
      _guard(() async => (await _remote.fetchHomeFeed()).toEntity());

  @override
  Future<CourseDetails> getCourseDetails() =>
      _guard(() async => (await _remote.fetchCourseDetails()).toEntity());

  @override
  Future<void> enroll(String courseId) =>
      _guard(() => _remote.enroll(courseId));

  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on NetworkException catch (e) {
      throw NetworkFailure(
        e.isTimeout
            ? 'The server is taking too long to respond.\nPlease try again.'
            : const NetworkFailure().message,
      );
    } on ServerException catch (e) {
      throw ServerFailure(
        e.statusCode == 404
            ? 'Data not found on the server (404).'
            : 'Server error (${e.statusCode}). Please try again later.',
        statusCode: e.statusCode,
      );
    } on ParsingException {
      throw const ParsingFailure();
    } on Failure {
      rethrow;
    } catch (_) {
      throw const UnexpectedFailure();
    }
  }
}
