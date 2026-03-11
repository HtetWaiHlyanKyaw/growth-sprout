import 'package:growth_sprout_e_learning_app/domain/entity/comment.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/completed_course.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/course.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/lesson.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/review.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/section.dart';

import '../../entity/enrolled_course.dart';

abstract class CourseRepo {
  Future<List<Course>> fetchAllCourses();
  Future<List<Section>> fetchSections(String courseId);
  Future<List<Review>> fetchReviews(String courseId);
  Future<List<Lesson>> fetchLessons(String courseId, String sectionId);
  Future<List<Comment>> fetchComments(
    String courseId,
    String sectionId,
    String lessonId,
  );
  Future<Course> fetchCourseById(String courseId);
  Future<List<EnrolledCourse>> getEnrolledCourses();
  Future<List<CompletedCourse>> getCompletedCourses();
  Future<Course> getCourseFromEnrolledCourse(EnrolledCourse enrolledCourse);
  Future<void> addEnrolledCourse(Course course);
  Future<bool> isEnrolledCourse(Course course);
  // Future<List<Course?>> fetchCoursesById(String courseId);
}
