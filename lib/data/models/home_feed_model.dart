import '../../core/utils/json_utils.dart';
import '../../domain/entities/home_feed.dart';

/// Data Transfer Objects for `GET /feed`.
///
/// They mirror the JSON exactly (serialization with `fromJson` / `toJson`)
/// and are converted into domain entities with `toEntity()`, so the rest of
/// the app does not depend on the server's JSON format.
class HomeFeedModel {
  final HomeHeaderModel header;
  final LearnedTodayModel learnedToday;
  final SectionLinkModel myCourses;
  final LearningPromptModel learningPrompt;
  final LearningPlanModel learningPlan;
  final MeetupModel meetup;

  const HomeFeedModel({
    required this.header,
    required this.learnedToday,
    required this.myCourses,
    required this.learningPrompt,
    required this.learningPlan,
    required this.meetup,
  });

  factory HomeFeedModel.fromJson(Json json) => HomeFeedModel(
    header: HomeHeaderModel.fromJson(jsonMap(json['header'])),
    learnedToday: LearnedTodayModel.fromJson(jsonMap(json['learnedToday'])),
    myCourses: SectionLinkModel.fromJson(jsonMap(json['myCourses'])),
    learningPrompt: LearningPromptModel.fromJson(
      jsonMap(json['learningPrompt']),
    ),
    learningPlan: LearningPlanModel.fromJson(jsonMap(json['learningPlan'])),
    meetup: MeetupModel.fromJson(jsonMap(json['meetup'])),
  );

  Json toJson() => {
    'header': header.toJson(),
    'learnedToday': learnedToday.toJson(),
    'myCourses': myCourses.toJson(),
    'learningPrompt': learningPrompt.toJson(),
    'learningPlan': learningPlan.toJson(),
    'meetup': meetup.toJson(),
  };

  HomeFeed toEntity() => HomeFeed(
    header: header.toEntity(),
    learnedToday: learnedToday.toEntity(),
    myCourses: myCourses.toEntity(),
    learningPrompt: learningPrompt.toEntity(),
    learningPlan: learningPlan.toEntity(),
    meetup: meetup.toEntity(),
  );
}

class HomeHeaderModel {
  final String greeting;
  final String subtitle;
  final String avatarUrl;
  final NotificationModel notification;

  const HomeHeaderModel({
    required this.greeting,
    required this.subtitle,
    required this.avatarUrl,
    required this.notification,
  });

  factory HomeHeaderModel.fromJson(Json json) => HomeHeaderModel(
    greeting: jsonString(json['greeting']),
    subtitle: jsonString(json['subtitle']),
    avatarUrl: jsonString(json['avatarUrl']),
    notification: NotificationModel.fromJson(jsonMap(json['notification'])),
  );

  Json toJson() => {
    'greeting': greeting,
    'subtitle': subtitle,
    'avatarUrl': avatarUrl,
    'notification': notification.toJson(),
  };

  HomeHeader toEntity() => HomeHeader(
    greeting: greeting,
    subtitle: subtitle,
    avatarUrl: avatarUrl,
    notification: notification.toEntity(),
  );
}

class NotificationModel {
  final bool hasUnread;
  final String iconUrl;

  const NotificationModel({required this.hasUnread, required this.iconUrl});

  factory NotificationModel.fromJson(Json json) => NotificationModel(
    hasUnread: jsonBool(json['hasUnread']),
    iconUrl: jsonString(json['iconUrl']),
  );

  Json toJson() => {'hasUnread': hasUnread, 'iconUrl': iconUrl};

  NotificationInfo toEntity() =>
      NotificationInfo(hasUnread: hasUnread, iconUrl: iconUrl);
}

class LearnedTodayModel {
  final String title;
  final int learnedMinutes;
  final int goalMinutes;
  final String formatted;
  final double progress;

  const LearnedTodayModel({
    required this.title,
    required this.learnedMinutes,
    required this.goalMinutes,
    required this.formatted,
    required this.progress,
  });

  factory LearnedTodayModel.fromJson(Json json) {
    final learned = jsonInt(json['learnedMinutes']);
    final goal = jsonInt(json['goalMinutes']);
    return LearnedTodayModel(
      title: jsonString(json['title']),
      learnedMinutes: learned,
      goalMinutes: goal,
      formatted: jsonString(json['formatted'], '${learned}min / ${goal}min'),
      // Prefer the server's value, otherwise compute it.
      progress: jsonDouble(
        json['progress'],
        goal > 0 ? learned / goal : 0,
      ).clamp(0.0, 1.0),
    );
  }

  Json toJson() => {
    'title': title,
    'learnedMinutes': learnedMinutes,
    'goalMinutes': goalMinutes,
    'formatted': formatted,
    'progress': progress,
  };

  LearnedToday toEntity() => LearnedToday(
    title: title,
    learnedMinutes: learnedMinutes,
    goalMinutes: goalMinutes,
    formatted: formatted,
    progress: progress,
  );
}

class SectionLinkModel {
  final String title;
  final String actionLabel;

  const SectionLinkModel({required this.title, required this.actionLabel});

  factory SectionLinkModel.fromJson(Json json) => SectionLinkModel(
    title: jsonString(json['title']),
    actionLabel: jsonString(json['actionLabel']),
  );

  Json toJson() => {'title': title, 'actionLabel': actionLabel};

  SectionLink toEntity() => SectionLink(title: title, actionLabel: actionLabel);
}

class LearningPromptModel {
  final String title;
  final String actionLabel;
  final String imageUrl;

  const LearningPromptModel({
    required this.title,
    required this.actionLabel,
    required this.imageUrl,
  });

  factory LearningPromptModel.fromJson(Json json) => LearningPromptModel(
    title: jsonString(json['title']),
    actionLabel: jsonString(json['actionLabel']),
    imageUrl: jsonString(json['imageUrl']),
  );

  Json toJson() => {
    'title': title,
    'actionLabel': actionLabel,
    'imageUrl': imageUrl,
  };

  LearningPrompt toEntity() => LearningPrompt(
    title: title,
    actionLabel: actionLabel,
    imageUrl: imageUrl,
  );
}

class LearningPlanModel {
  final String title;
  final List<LearningPlanItemModel> items;

  const LearningPlanModel({required this.title, required this.items});

  factory LearningPlanModel.fromJson(Json json) => LearningPlanModel(
    title: jsonString(json['title']),
    items: jsonList(json['items']).map(LearningPlanItemModel.fromJson).toList(),
  );

  Json toJson() => {
    'title': title,
    'items': [for (final i in items) i.toJson()],
  };

  LearningPlan toEntity() =>
      LearningPlan(title: title, items: [for (final i in items) i.toEntity()]);
}

class LearningPlanItemModel {
  final String id;
  final String title;
  final int completed;
  final int total;
  final double progress;
  final String progressIconUrl;

  const LearningPlanItemModel({
    required this.id,
    required this.title,
    required this.completed,
    required this.total,
    required this.progress,
    required this.progressIconUrl,
  });

  factory LearningPlanItemModel.fromJson(Json json) {
    final completed = jsonInt(json['completed']);
    final total = jsonInt(json['total']);
    return LearningPlanItemModel(
      id: jsonString(json['id']),
      title: jsonString(json['title']),
      completed: completed,
      total: total,
      progress: jsonDouble(
        json['progress'],
        total > 0 ? completed / total : 0,
      ).clamp(0.0, 1.0),
      progressIconUrl: jsonString(json['progressIconUrl']),
    );
  }

  Json toJson() => {
    'id': id,
    'title': title,
    'completed': completed,
    'total': total,
    'progress': progress,
    'progressIconUrl': progressIconUrl,
  };

  LearningPlanItem toEntity() => LearningPlanItem(
    id: id,
    title: title,
    completed: completed,
    total: total,
    progress: progress,
    progressIconUrl: progressIconUrl,
  );
}

class MeetupModel {
  final String title;
  final String subtitle;
  final String imageUrl;

  const MeetupModel({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
  });

  factory MeetupModel.fromJson(Json json) => MeetupModel(
    title: jsonString(json['title']),
    subtitle: jsonString(json['subtitle']),
    imageUrl: jsonString(json['imageUrl']),
  );

  Json toJson() => {'title': title, 'subtitle': subtitle, 'imageUrl': imageUrl};

  Meetup toEntity() =>
      Meetup(title: title, subtitle: subtitle, imageUrl: imageUrl);
}
