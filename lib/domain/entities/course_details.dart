/// Domain entities for the Course Overview page
/// (`GET /lab2026/v4/feed/details`).
class CourseDetails {
  final String navigationTitle;
  final String backIconUrl;
  final Course course;
  final CourseActions actions;
  final CourseUiIcons uiIcons;

  const CourseDetails({
    required this.navigationTitle,
    required this.backIconUrl,
    required this.course,
    required this.actions,
    required this.uiIcons,
  });

  CourseDetails copyWith({Course? course}) => CourseDetails(
    navigationTitle: navigationTitle,
    backIconUrl: backIconUrl,
    course: course ?? this.course,
    actions: actions,
    uiIcons: uiIcons,
  );

  /// Same course with every lesson unlocked (after a successful enroll).
  CourseDetails unlockAllLessons() => copyWith(
    course: course.copyWith(
      lessons: [for (final l in course.lessons) l.copyWith(locked: false)],
    ),
  );
}

class Course {
  final String id;
  final String title;
  final String duration;
  final int durationMinutes;
  final int lessonCount;
  final double rating;
  final CourseHero hero;
  final List<CourseTab> tabs;
  final String selectedTabId;
  final List<Lesson> lessons;
  final String description;

  const Course({
    required this.id,
    required this.title,
    required this.duration,
    required this.durationMinutes,
    required this.lessonCount,
    required this.rating,
    required this.hero,
    required this.tabs,
    required this.selectedTabId,
    required this.lessons,
    required this.description,
  });

  Course copyWith({List<Lesson>? lessons}) => Course(
    id: id,
    title: title,
    duration: duration,
    durationMinutes: durationMinutes,
    lessonCount: lessonCount,
    rating: rating,
    hero: hero,
    tabs: tabs,
    selectedTabId: selectedTabId,
    lessons: lessons ?? this.lessons,
    description: description,
  );
}

class CourseHero {
  final String label;
  final String imageUrl;
  final String playIconUrl;
  final int videoCount;
  final int classCount;

  const CourseHero({
    required this.label,
    required this.imageUrl,
    required this.playIconUrl,
    required this.videoCount,
    required this.classCount,
  });
}

class CourseTab {
  final String id;
  final String label;

  const CourseTab({required this.id, required this.label});
}

class Lesson {
  final String id;
  final String title;

  /// "mm:ss" as sent by the server.
  final String duration;
  final int durationSeconds;
  final bool completed;
  final bool locked;
  final String playIconUrl;
  final String arrowIconUrl;

  const Lesson({
    required this.id,
    required this.title,
    required this.duration,
    required this.durationSeconds,
    required this.completed,
    required this.locked,
    required this.playIconUrl,
    required this.arrowIconUrl,
  });

  /// Text shown under the title, e.g. "04:28 min".
  String get durationLabel => '$duration min';

  Lesson copyWith({bool? locked, bool? completed}) => Lesson(
    id: id,
    title: title,
    duration: duration,
    durationSeconds: durationSeconds,
    completed: completed ?? this.completed,
    locked: locked ?? this.locked,
    playIconUrl: playIconUrl,
    arrowIconUrl: arrowIconUrl,
  );
}

class CourseActions {
  final String priceLabel;
  final num priceAmount;
  final String currency;
  final String enrollLabel;
  final bool enrollEnabled;

  const CourseActions({
    required this.priceLabel,
    required this.priceAmount,
    required this.currency,
    required this.enrollLabel,
    required this.enrollEnabled,
  });

  bool get isFree => priceAmount == 0;
}

class CourseUiIcons {
  final String durationIconUrl;
  final String lessonsIconUrl;
  final String ratingIconUrl;

  const CourseUiIcons({
    required this.durationIconUrl,
    required this.lessonsIconUrl,
    required this.ratingIconUrl,
  });
}
