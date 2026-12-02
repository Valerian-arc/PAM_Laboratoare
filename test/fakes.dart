import 'dart:convert';
import 'dart:io';

import 'package:copiere_interfata_lab2/core/error/failures.dart';
import 'package:copiere_interfata_lab2/data/models/course_details_model.dart';
import 'package:copiere_interfata_lab2/data/models/home_feed_model.dart';
import 'package:copiere_interfata_lab2/domain/entities/course_details.dart';
import 'package:copiere_interfata_lab2/domain/entities/home_feed.dart';
import 'package:copiere_interfata_lab2/domain/repositories/learning_repository.dart';

/// Real responses of the v4 API, saved in `test/fixtures/`.
String fixture(String name) => File('test/fixtures/$name').readAsStringSync();

Map<String, dynamic> fixtureJson(String name) =>
    jsonDecode(fixture(name)) as Map<String, dynamic>;

/// Repository backed by the API fixtures, without network, that can be
/// told to fail.
class FakeLearningRepository implements LearningRepository {
  bool shouldFail;
  int homeCalls = 0;
  int courseCalls = 0;
  final List<String> enrolledCourses = [];

  FakeLearningRepository({this.shouldFail = false});

  @override
  Future<HomeFeed> getHomeFeed() async {
    homeCalls++;
    if (shouldFail) throw const NetworkFailure();
    return HomeFeedModel.fromJson(fixtureJson('feed.json')).toEntity();
  }

  @override
  Future<CourseDetails> getCourseDetails() async {
    courseCalls++;
    if (shouldFail) throw const NetworkFailure();
    return CourseDetailsModel.fromJson(fixtureJson('details.json')).toEntity();
  }

  @override
  Future<void> enroll(String courseId) async {
    if (shouldFail) throw const NetworkFailure();
    enrolledCourses.add(courseId);
  }
}
