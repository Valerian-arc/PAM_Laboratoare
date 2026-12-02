/// Domain entities for the Home page (`GET /lab2026/v4/feed`).
///
/// Plain Dart classes: no JSON, no Flutter, no HTTP. The data layer converts
/// the server response into these objects, the UI only ever sees them.
class HomeFeed {
  final HomeHeader header;
  final LearnedToday learnedToday;
  final SectionLink myCourses;
  final LearningPrompt learningPrompt;
  final LearningPlan learningPlan;
  final Meetup meetup;

  const HomeFeed({
    required this.header,
    required this.learnedToday,
    required this.myCourses,
    required this.learningPrompt,
    required this.learningPlan,
    required this.meetup,
  });

  HomeFeed copyWith({HomeHeader? header}) => HomeFeed(
    header: header ?? this.header,
    learnedToday: learnedToday,
    myCourses: myCourses,
    learningPrompt: learningPrompt,
    learningPlan: learningPlan,
    meetup: meetup,
  );
}

class HomeHeader {
  final String greeting;
  final String subtitle;
  final String avatarUrl;
  final NotificationInfo notification;

  const HomeHeader({
    required this.greeting,
    required this.subtitle,
    required this.avatarUrl,
    required this.notification,
  });

  HomeHeader copyWith({NotificationInfo? notification}) => HomeHeader(
    greeting: greeting,
    subtitle: subtitle,
    avatarUrl: avatarUrl,
    notification: notification ?? this.notification,
  );
}

class NotificationInfo {
  final bool hasUnread;
  final String iconUrl;

  const NotificationInfo({required this.hasUnread, required this.iconUrl});

  NotificationInfo copyWith({bool? hasUnread}) => NotificationInfo(
    hasUnread: hasUnread ?? this.hasUnread,
    iconUrl: iconUrl,
  );
}

class LearnedToday {
  final String title;
  final int learnedMinutes;
  final int goalMinutes;
  final String formatted;

  /// Between 0 and 1.
  final double progress;

  const LearnedToday({
    required this.title,
    required this.learnedMinutes,
    required this.goalMinutes,
    required this.formatted,
    required this.progress,
  });
}

class SectionLink {
  final String title;
  final String actionLabel;

  const SectionLink({required this.title, required this.actionLabel});
}

class LearningPrompt {
  final String title;
  final String actionLabel;
  final String imageUrl;

  const LearningPrompt({
    required this.title,
    required this.actionLabel,
    required this.imageUrl,
  });
}

class LearningPlan {
  final String title;
  final List<LearningPlanItem> items;

  const LearningPlan({required this.title, required this.items});
}

class LearningPlanItem {
  final String id;
  final String title;
  final int completed;
  final int total;

  /// Between 0 and 1.
  final double progress;
  final String progressIconUrl;

  const LearningPlanItem({
    required this.id,
    required this.title,
    required this.completed,
    required this.total,
    required this.progress,
    required this.progressIconUrl,
  });
}

class Meetup {
  final String title;
  final String subtitle;
  final String imageUrl;

  const Meetup({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
  });
}
