import 'package:growth_sprout_e_learning_app/domain/entity/course.dart';

abstract class MockDomainRepo {
  Future<List<Course>> getAllCourses();
  Future<Course> getCourseById(String id);
  Future<List<Course>?> getCourseListByIds(List<String> ids);
  Future<List<Course>?> getEnrolledCourses();
  Future<List<Course>?> getCompletedCourses();
}
