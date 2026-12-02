import '../../core/utils/json_utils.dart';
import '../../domain/entities/course_details.dart';

/// Data Transfer Objects for `GET /feed/details`.
class CourseDetailsModel {
  final String navigationTitle;
  final String backIconUrl;
  final CourseModel course;
  final CourseActionsModel actions;
  final CourseUiIconsModel uiIcons;

  const CourseDetailsModel({
    required this.navigationTitle,
    required this.backIconUrl,
    required this.course,
    required this.actions,
    required this.uiIcons,
  });

  factory CourseDetailsModel.fromJson(Json json) {
    final navigation = jsonMap(json['navigation']);
    return CourseDetailsModel(
      navigationTitle: jsonString(navigation['title']),
      backIconUrl: jsonString(navigation['backIconUrl']),
      course: CourseModel.fromJson(jsonMap(json['course'])),
      actions: CourseActionsModel.fromJson(jsonMap(json['actions'])),
      uiIcons: CourseUiIconsModel.fromJson(jsonMap(json['uiIcons'])),
    );
  }

  Json toJson() => {
    'navigation': {'title': navigationTitle, 'backIconUrl': backIconUrl},
    'course': course.toJson(),
    'actions': actions.toJson(),
    'uiIcons': uiIcons.toJson(),
  };

  CourseDetails toEntity() => CourseDetails(
    navigationTitle: navigationTitle,
    backIconUrl: backIconUrl,
    course: course.toEntity(),
    actions: actions.toEntity(),
    uiIcons: uiIcons.toEntity(),
  );
}

class CourseModel {
  final String id;
  final String title;
  final String duration;
  final int durationMinutes;
  final int lessonCount;
  final double rating;
  final CourseHeroModel hero;
  final List<CourseTabModel> tabs;
  final String selectedTabId;
  final List<LessonModel> lessons;
  final String description;

  const CourseModel({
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

  factory CourseModel.fromJson(Json json) {
    final tabsJson = jsonMap(json['tabs']);
    final tabs = jsonList(tabsJson['items'])
        .map(CourseTabModel.fromJson)
        .toList();
    final lessons = jsonList(json['lessons'])
        .map(LessonModel.fromJson)
        .toList();
    return CourseModel(
      id: jsonString(json['id']),
      title: jsonString(json['title']),
      duration: jsonString(json['duration']),
      durationMinutes: jsonInt(json['durationMinutes']),
      lessonCount: jsonInt(json['lessonCount'], lessons.length),
      rating: jsonDouble(json['rating']),
      hero: CourseHeroModel.fromJson(jsonMap(json['hero'])),
      tabs: tabs,
      selectedTabId: jsonString(
        tabsJson['selected'],
        tabs.isNotEmpty ? tabs.first.id : '',
      ),
      lessons: lessons,
      description: jsonString(jsonMap(json['description'])['text']),
    );
  }

  Json toJson() => {
    'id': id,
    'title': title,
    'duration': duration,
    'durationMinutes': durationMinutes,
    'lessonCount': lessonCount,
    'rating': rating,
    'hero': hero.toJson(),
    'tabs': {
      'selected': selectedTabId,
      'items': [for (final t in tabs) t.toJson(selectedTabId)],
    },
    'lessons': [for (final l in lessons) l.toJson()],
    'description': {'text': description},
  };

  Course toEntity() => Course(
    id: id,
    title: title,
    duration: duration,
    durationMinutes: durationMinutes,
    lessonCount: lessonCount,
    rating: rating,
    hero: hero.toEntity(),
    tabs: [for (final t in tabs) t.toEntity()],
    selectedTabId: selectedTabId,
    lessons: [for (final l in lessons) l.toEntity()],
    description: description,
  );
}

class CourseHeroModel {
  final String label;
  final String imageUrl;
  final String playIconUrl;
  final int videoCount;
  final int classCount;

  const CourseHeroModel({
    required this.label,
    required this.imageUrl,
    required this.playIconUrl,
    required this.videoCount,
    required this.classCount,
  });

  factory CourseHeroModel.fromJson(Json json) => CourseHeroModel(
    label: jsonString(json['label']),
    imageUrl: jsonString(json['imageUrl']),
    playIconUrl: jsonString(json['playIconUrl']),
    videoCount: jsonInt(json['videoCount']),
    classCount: jsonInt(json['classCount']),
  );

  Json toJson() => {
    'label': label,
    'imageUrl': imageUrl,
    'playIconUrl': playIconUrl,
    'videoCount': videoCount,
    'classCount': classCount,
  };

  CourseHero toEntity() => CourseHero(
    label: label,
    imageUrl: imageUrl,
    playIconUrl: playIconUrl,
    videoCount: videoCount,
    classCount: classCount,
  );
}

class CourseTabModel {
  final String id;
  final String label;

  const CourseTabModel({required this.id, required this.label});

  factory CourseTabModel.fromJson(Json json) => CourseTabModel(
    id: jsonString(json['id']),
    label: jsonString(json['label']),
  );

  Json toJson(String selectedTabId) => {
    'id': id,
    'label': label,
    'selected': id == selectedTabId,
  };

  CourseTab toEntity() => CourseTab(id: id, label: label);
}

class LessonModel {
  final String id;
  final String title;
  final String duration;
  final int durationSeconds;
  final bool completed;
  final bool locked;
  final String playIconUrl;
  final String arrowIconUrl;

  const LessonModel({
    required this.id,
    required this.title,
    required this.duration,
    required this.durationSeconds,
    required this.completed,
    required this.locked,
    required this.playIconUrl,
    required this.arrowIconUrl,
  });

  factory LessonModel.fromJson(Json json) => LessonModel(
    id: jsonString(json['id']),
    title: jsonString(json['title']),
    duration: jsonString(json['duration']),
    durationSeconds: jsonInt(json['durationSeconds']),
    completed: jsonBool(json['completed']),
    locked: jsonBool(json['locked']),
    playIconUrl: jsonString(json['playIconUrl']),
    arrowIconUrl: jsonString(json['arrowIconUrl']),
  );

  Json toJson() => {
    'id': id,
    'title': title,
    'duration': duration,
    'durationSeconds': durationSeconds,
    'completed': completed,
    'locked': locked,
    'playIconUrl': playIconUrl,
    'arrowIconUrl': arrowIconUrl,
  };

  Lesson toEntity() => Lesson(
    id: id,
    title: title,
    duration: duration,
    durationSeconds: durationSeconds,
    completed: completed,
    locked: locked,
    playIconUrl: playIconUrl,
    arrowIconUrl: arrowIconUrl,
  );
}

class CourseActionsModel {
  final String priceLabel;
  final num priceAmount;
  final String currency;
  final String enrollLabel;
  final bool enrollEnabled;

  const CourseActionsModel({
    required this.priceLabel,
    required this.priceAmount,
    required this.currency,
    required this.enrollLabel,
    required this.enrollEnabled,
  });

  factory CourseActionsModel.fromJson(Json json) {
    final price = jsonMap(json['price']);
    final enroll = jsonMap(json['enroll']);
    return CourseActionsModel(
      priceLabel: jsonString(price['label']),
      priceAmount: price['amount'] is num ? price['amount'] as num : 0,
      currency: jsonString(price['currency'], 'USD'),
      enrollLabel: jsonString(enroll['label'], 'Enroll Now'),
      enrollEnabled: jsonBool(enroll['enabled'], true),
    );
  }

  Json toJson() => {
    'price': {'label': priceLabel, 'amount': priceAmount, 'currency': currency},
    'enroll': {'label': enrollLabel, 'enabled': enrollEnabled},
  };

  CourseActions toEntity() => CourseActions(
    priceLabel: priceLabel,
    priceAmount: priceAmount,
    currency: currency,
    enrollLabel: enrollLabel,
    enrollEnabled: enrollEnabled,
  );
}

class CourseUiIconsModel {
  final String durationIconUrl;
  final String lessonsIconUrl;
  final String ratingIconUrl;

  const CourseUiIconsModel({
    required this.durationIconUrl,
    required this.lessonsIconUrl,
    required this.ratingIconUrl,
  });

  factory CourseUiIconsModel.fromJson(Json json) => CourseUiIconsModel(
    durationIconUrl: jsonString(json['durationIconUrl']),
    lessonsIconUrl: jsonString(json['lessonsIconUrl']),
    ratingIconUrl: jsonString(json['ratingIconUrl']),
  );

  Json toJson() => {
    'durationIconUrl': durationIconUrl,
    'lessonsIconUrl': lessonsIconUrl,
    'ratingIconUrl': ratingIconUrl,
  };

  CourseUiIcons toEntity() => CourseUiIcons(
    durationIconUrl: durationIconUrl,
    lessonsIconUrl: lessonsIconUrl,
    ratingIconUrl: ratingIconUrl,
  );
}
