import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/completed_course.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/enrolled_course.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/data/firebase_auth_repo.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/domain/entities/app_user.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/cubits/auth_cubit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/entity/comment.dart';
import '../../domain/entity/course.dart';
import '../../domain/entity/lesson.dart';
import '../../domain/entity/review.dart';
import '../../domain/entity/section.dart';
import '../../domain/repo/Course/course_repo.dart';
import '../../service_locator.dart';

class FirestoreCourseRepo extends CourseRepo {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final supabase = sl<SupabaseClient>();
  // final authRepo = sl<FirebaseAuthRepo>();

  //GET ALL COURSES
  @override
  Future<List<Course>> fetchAllCourses() async {
    try {
      final courseSnapshot = await _firestore.collection('courses').get();

      return await Future.wait(
        courseSnapshot.docs.map((courseDoc) async {
          final courseId = courseDoc.id;
          final courseData = courseDoc.data();

          //FETCH SECTIONS
          final sections = await fetchSections(courseId);

          //FETCH REVIEWS
          final reviews = await fetchReviews(courseId);

          return _convertCourse(
            Course.fromJson(courseId, courseData, sections, reviews),
          );
        }),
      );
    } catch (e) {
      debugPrint('Failed to fetch courses: $e');
      throw Exception('Failed to fetch courses: $e');
    }
  }

  //GET COURSES BY ID
  @override
  Future<Course> fetchCourseById(String courseId) async {
    try {
      final doc = await _firestore.collection('courses').doc(courseId).get();
      // if (!doc.exists) return null;

      final courseData = doc.data()!;
      final sections = await fetchSections(courseId);
      final reviews = await fetchReviews(courseId);

      return Course.fromJson(courseId, courseData, sections, reviews);
    } catch (e) {
      debugPrint('Failed to fetch course by ID: $e');
      throw Exception('Failed to fetch course by ID: $e');
    }
  }

  //GET SECTIONS
  @override
  Future<List<Section>> fetchSections(String courseId) async {
    try {
      final sectionSnapshot = await _firestore
          .collection('courses')
          .doc(courseId)
          .collection('sections')
          .get();

      return await Future.wait(
        sectionSnapshot.docs.map((sectionDoc) async {
          final sectionId = sectionDoc.id;
          final sectionData = sectionDoc.data();

          final lessons = await fetchLessons(courseId, sectionId);
          return Section.fromJson(sectionData, sectionId, lessons);
        }),
      );
    } catch (e) {
      debugPrint('Failed to fetch sections: $e');
      throw Exception('Failed to fetch sections: $e');
    }
  }

  //GET LESSONS
  @override
  Future<List<Lesson>> fetchLessons(String courseId, String sectionId) async {
    try {
      final lessonSnapshot = await _firestore
          .collection('courses')
          .doc(courseId)
          .collection('sections')
          .doc(sectionId)
          .collection('lessons')
          .get();

      return await Future.wait(
        lessonSnapshot.docs.map((lessonDoc) async {
          final lessonId = lessonDoc.id;
          final lessonData = lessonDoc.data();
          // print('Lesson Id' + lessonId);
          // print('Lesson data' + lessonData.toString());
          // print('section Id' + sectionId);
          // print('course Id' + courseId);

          final comments = await fetchComments(courseId, sectionId, lessonId);
          // print('comments' + comments.toString());
          return Lesson.fromJson(lessonData, lessonId, courseId, comments);
        }),
      );
    } catch (e) {
      debugPrint('Failed to fetch lessons: $e');
      throw Exception('Failed to fetch lessons: $e');
    }
  }

  //GET REVIEWS
  @override
  Future<List<Review>> fetchReviews(String courseId) async {
    try {
      final reviewSnapshot = await _firestore
          .collection('courses')
          .doc(courseId)
          .collection('reviews')
          .get();

      return reviewSnapshot.docs
          .map((review) => Review.fromJson(review.data()))
          .toList();
    } catch (e) {
      debugPrint('Failed to fetch reviews: $e');
      throw Exception('Failed to fetch reviews: $e');
    }
  }

  //GET COMMENTS
  @override
  Future<List<Comment>> fetchComments(
    String courseId,
    String sectionId,
    String lessonId,
  ) async {
    try {
      final commentSnapshot = await _firestore
          .collection('courses')
          .doc(courseId)
          .collection('sections')
          .doc(sectionId)
          .collection('lessons')
          .doc(lessonId)
          .collection('comments')
          .get();

      return commentSnapshot.docs
          .map((comment) => Comment.fromJson(comment.data()))
          .toList();
    } catch (e) {
      debugPrint('Failed to fetch comments: $e');
      throw Exception('Failed to fetch comments: $e');
    }
  }

  @override
  Future<List<EnrolledCourse>> getEnrolledCourses() async {
    try {
      final authRepo = FirebaseAuthRepo();
      final user = await authRepo.getCurrentUser();
      final userId = user!.id;
      final enrolledCoursesSnapshot = await _firestore
          .collection('users')
          .doc(userId)
          .collection('enrolled_courses')
          .get();

      final enrolledCourses = await enrolledCoursesSnapshot.docs
          .map(
            (enrolledCourse) => _convertEnrolledCourse(
              EnrolledCourse.fromJson(enrolledCourse.data()),
            ),
          )
          .toList();
      // final List<Course> courses = await Future.wait(
      //   enrolledCourseIds.map((id) => fetchCourseById(id)),
      // );

      return enrolledCourses;
    } catch (e) {
      debugPrint('Failed to fetch enrolled courses: $e');
      throw Exception('Failed to fetch enrolled courses: $e');
    }
  }

  @override
  Future<List<CompletedCourse>> getCompletedCourses() async {
    try {
      final authRepo = FirebaseAuthRepo();
      final user = await authRepo.getCurrentUser();
      final userId = user!.id;
      final completedCourseSnapshot = await _firestore
          .collection('users')
          .doc(userId)
          .collection('completed_courses')
          .get();

      final completedCourses = await completedCourseSnapshot.docs
          .map(
            (completedCourse) =>
                CompletedCourse.fromJson(completedCourse.data()),
          )
          .toList();
      // final List<Course> courses = await Future.wait(
      //   enrolledCourseIds.map((id) => fetchCourseById(id)),
      // );

      return completedCourses;
    } catch (e) {
      debugPrint('Failed to fetch completed courses: $e');
      throw Exception('Failed to fetch completed courses: $e');
    }
  }

  @override
  Future<Course> getCourseFromEnrolledCourse(
    EnrolledCourse enrolledCourse,
  ) async {
    try {
      final courseId = enrolledCourse.courseId;
      return await fetchCourseById(courseId);
    } catch (e) {
      debugPrint('Failed to fetch course from enrolled course $e');
      throw Exception('Failed to fetch course from enrolled course $e');
    }
  }

  Future<Course> getCourseFromCompletedCourse(
    CompletedCourse completedCourse,
  ) async {
    try {
      final courseId = completedCourse.courseId;
      return await fetchCourseById(courseId);
    } catch (e) {
      debugPrint('Failed to fetch course from completed course $e');
      throw Exception('Failed to fetch course from completed course $e');
    }
  }

  @override
  Future<void> addEnrolledCourse(Course course) async {
    try {
      final authRepo = FirebaseAuthRepo();
      final appUser = await authRepo.getCurrentUser();
      final userId = appUser!.id;
      final courseDoc = _firestore
          .collection('users')
          .doc(userId)
          .collection('enrolled_courses')
          .doc(course.id);
      final data = await courseDoc.get();
      if (data.exists) {
        throw AuthException('course already enrolled');
      }
      final String posterUrl = _stripPosterUrl(course.posterUrl);
      await courseDoc.set({
        'courseId': course.id,
        'enrolledAt': Timestamp.now(),
        'instructorId': course.instructorId,
        'instructorName': course.instructorName,
        'posterUrl': posterUrl,
        'progress': 0.0,
        'title': course.title,
      });
    } catch (e) {
      debugPrint('Failed to add enrolled course $e');
      throw Exception('Failed to add enrolled course $e');
    }
  }

  @override
  Future<bool> isEnrolledCourse(Course course) async {
    try {
      final authRepo = FirebaseAuthRepo();
      final appUser = await authRepo.getCurrentUser();
      final userId = appUser!.id;
      final courseDoc = _firestore
          .collection('users')
          .doc(userId)
          .collection('enrolled_courses')
          .doc(course.id);
      final data = await courseDoc.get();
      if (data.exists) {
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Failed to find enrolled course $e');
      throw Exception('Failed to find enrolled course $e');
    }
  }

  String _convertPosterUrl(String url) {
    return supabase.storage
        .from('growth-sprout-e-learning-app')
        .getPublicUrl(url);
  }

  String _stripPosterUrl(String fullUrl) {
    // Generate the base path just like the conversion function
    final basePath = supabase.storage
        .from('growth-sprout-e-learning-app')
        .getPublicUrl('');

    // Remove the basePath from fullUrl
    return fullUrl.replaceFirst(basePath, '');
  }

  //
  EnrolledCourse _convertEnrolledCourse(EnrolledCourse course) {
    final convertedPosterUrl = _convertPosterUrl(course.posterUrl);
    return EnrolledCourse(
      courseId: course.courseId,
      title: course.title,
      instructorName: course.instructorName,
      posterUrl: convertedPosterUrl,
      instructorId: course.instructorId,
      progress: course.progress,
      enrolledAt: course.enrolledAt,
    );
  }

  Course _convertCourse(Course course) {
    final convertedPosterUrl = _convertPosterUrl(course.posterUrl);
    return Course(
      id: course.id,
      title: course.title,
      posterUrl: convertedPosterUrl,
      price: course.price,
      description: course.description,
      rating: course.rating,
      categoryId: course.categoryId,
      instructorId: course.instructorId,
      instructorName: course.instructorName,
      timestamp: course.timestamp,
      sections: course.sections,
      reviews: course.reviews,
    );
  }
}
