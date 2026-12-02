import 'package:copiere_interfata_lab2/data/models/course_details_model.dart';
import 'package:copiere_interfata_lab2/data/models/home_feed_model.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fakes.dart';

void main() {
  test('GET /feed response is deserialized into the Home entity', () {
    final home = HomeFeedModel.fromJson(fixtureJson('feed.json')).toEntity();
    expect(home.header.greeting, 'Hi, Kristin');
    expect(home.header.notification.hasUnread, isTrue);
    expect(home.learnedToday.learnedMinutes, 46);
    expect(home.learnedToday.goalMinutes, 60);
    expect(home.learningPlan.items, hasLength(2));
    expect(home.learningPlan.items.first.title, 'Packaging Design');
    expect(home.learningPlan.items.first.completed, 40);
    expect(home.meetup.title, 'Meetup');
  });

  test('GET /feed/details response is deserialized into CourseDetails', () {
    final page = CourseDetailsModel.fromJson(fixtureJson('details.json'))
        .toEntity();
    final course = page.course;
    expect(page.navigationTitle, 'Course Overview');
    expect(course.title, 'React Front To back');
    expect(course.rating, 4.9);
    expect(course.hero.videoCount, 75);
    expect(course.hero.classCount, 35);
    expect(course.selectedTabId, 'lessons');
    expect(course.tabs.map((t) => t.label), ['Lessons', 'Description']);
    expect(course.lessons, hasLength(4));
    expect(course.lessons.first.durationLabel, '04:28 min');
    expect(course.lessons.last.locked, isTrue);
    expect(page.actions.priceLabel, 'Free');
    expect(page.actions.isFree, isTrue);
  });

  test('toJson serializes back to the same JSON the server sent', () {
    final feed = fixtureJson('feed.json');
    expect(HomeFeedModel.fromJson(feed).toJson(), feed);

    final details = fixtureJson('details.json');
    expect(CourseDetailsModel.fromJson(details).toJson(), details);
  });

  test('missing or wrongly typed fields fall back to safe defaults', () {
    final item = LearningPlanItemModel.fromJson({'completed': 3, 'total': '?'});
    expect(item.title, '');
    expect(item.total, 0);
    expect(item.progress, 0);

    final lesson = LessonModel.fromJson(const {});
    expect(lesson.locked, isFalse);

    final learned = LearnedTodayModel.fromJson({
      'learnedMinutes': 30,
      'goalMinutes': 60,
    });
    expect(learned.progress, 0.5); // computed when not provided
  });
}
