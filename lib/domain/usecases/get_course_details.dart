import '../entities/course_details.dart';
import '../repositories/learning_repository.dart';

/// Use case: load the data for the Course Overview page.
class GetCourseDetails {
  final LearningRepository _repository;

  const GetCourseDetails(this._repository);

  Future<CourseDetails> call() => _repository.getCourseDetails();
}
