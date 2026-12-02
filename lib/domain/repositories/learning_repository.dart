import '../entities/course_details.dart';
import '../entities/home_feed.dart';

/// Contract between the domain layer and the data layer.
///
/// The domain only knows this interface; the implementation
/// (`LearningRepositoryImpl`, in the data layer) decides where the data comes
/// from (here: the REST API). Every method throws a `Failure` on error.
abstract interface class LearningRepository {
  Future<HomeFeed> getHomeFeed();

  Future<CourseDetails> getCourseDetails();

  /// Enrolls the user in a course. Completes when the enrollment is confirmed.
  Future<void> enroll(String courseId);
}
