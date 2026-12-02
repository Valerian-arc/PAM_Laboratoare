import 'package:flutter/foundation.dart';

import '../../core/error/failures.dart';
import '../../domain/entities/course_details.dart';
import '../../domain/usecases/enroll_in_course.dart';
import '../../domain/usecases/get_course_details.dart';
import 'load_status.dart';

/// State of the Course Overview page.
class CourseOverviewProvider extends ChangeNotifier {
  final GetCourseDetails _getCourseDetails;
  final EnrollInCourse _enrollInCourse;

  CourseOverviewProvider(this._getCourseDetails, this._enrollInCourse);

  LoadStatus _status = LoadStatus.initial;
  CourseDetails? _data;
  String? _error;
  String _selectedTabId = '';
  String? _selectedLessonId;
  bool _isEnrolled = false;
  bool _isEnrolling = false;

  LoadStatus get status => _status;
  CourseDetails? get data => _data;
  String? get error => _error;
  String get selectedTabId => _selectedTabId;
  String? get selectedLessonId => _selectedLessonId;
  bool get isEnrolled => _isEnrolled;
  bool get isEnrolling => _isEnrolling;

  List<Lesson> get lessons => _data?.course.lessons ?? const [];

  bool get canEnroll =>
      (_data?.actions.enrollEnabled ?? false) && !_isEnrolled && !_isEnrolling;

  Future<void> load({bool refresh = false}) async {
    if (_status == LoadStatus.loading) return;
    _status = LoadStatus.loading;
    _error = null;
    if (!refresh) _data = null;
    notifyListeners();

    try {
      final data = await _getCourseDetails();
      // Keep lessons unlocked if the user already enrolled.
      _data = _isEnrolled ? data.unlockAllLessons() : data;
      if (_selectedTabId.isEmpty) _selectedTabId = data.course.selectedTabId;
      // First available lesson is the "current" one, as in the design.
      _selectedLessonId ??= _firstUnlocked(data.course.lessons)?.id;
      _status = LoadStatus.success;
    } on Failure catch (f) {
      _error = f.message;
      _status = _data == null ? LoadStatus.failure : LoadStatus.success;
    }
    notifyListeners();
  }

  void selectTab(String tabId) {
    if (tabId == _selectedTabId) return;
    _selectedTabId = tabId;
    notifyListeners();
  }

  /// Returns `false` when the lesson is locked and cannot be selected.
  bool selectLesson(Lesson lesson) {
    if (lesson.locked) return false;
    if (_selectedLessonId != lesson.id) {
      _selectedLessonId = lesson.id;
      notifyListeners();
    }
    return true;
  }

  /// Enrolls the user; on success every lesson is unlocked.
  Future<bool> enroll() async {
    final data = _data;
    if (data == null || !canEnroll) return false;
    _isEnrolling = true;
    notifyListeners();
    try {
      _data = await _enrollInCourse(data);
      _isEnrolled = true;
      return true;
    } on Failure catch (f) {
      _error = f.message;
      return false;
    } finally {
      _isEnrolling = false;
      notifyListeners();
    }
  }

  static Lesson? _firstUnlocked(List<Lesson> lessons) {
    for (final l in lessons) {
      if (!l.locked) return l;
    }
    return null;
  }
}
