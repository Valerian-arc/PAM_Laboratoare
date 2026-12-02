import '../entities/course_details.dart';
import '../repositories/learning_repository.dart';

/// Use case: enroll in a course.
///
/// Business rule: after a successful enrollment every lesson becomes
/// available, so the use case returns the course with all lessons unlocked.
class EnrollInCourse {
  final LearningRepository _repository;

  const EnrollInCourse(this._repository);

  Future<CourseDetails> call(CourseDetails details) async {
    await _repository.enroll(details.course.id);
    return details.unlockAllLessons();
  }
}
