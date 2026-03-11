import 'package:flutter/cupertino.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/comment.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/completed_course.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/course.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/enrolled_course.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/lesson.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/section.dart';
import 'package:growth_sprout_e_learning_app/domain/repo/mock_domain_repo.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../domain/entity/review.dart';
import '../service_locator.dart';

class MockRepo extends MockDomainRepo {
  final supabase = sl<SupabaseClient>();
  final _courses = [
    Course(
      id: 'cs_1',
      title: 'Flutter Fundamentals',
      posterUrl: 'course_materials/course_1.jpg',
      rating: 4,
      categoryId: 'ct_1',
      instructorId: 'it_1',
      instructorName: 'Jaz Miler',
      timestamp: DateTime.now(),
      price: null,
      description:
          'Master the fundamentals of Flutter and Dart to build high-performance mobile applications for both Android and iOS. This course guides you through real-world projects, UI design principles, and state management techniques with a hands-on, structured approach.',
      sections: [
        Section(
          id: 'ct_1_sc_1',
          title: '1. Getting Started with Flutter',
          lessons: [
            Lesson(
              id: 'sc_1_ls_1',
              courseId: 'cs_1',
              title: 'Installing Flutter and Setting Up the Environment',
              mediaUrl:
                  'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
              mediaType: MediaType.video,
              duration: 800,
              comments: [
                Comment(
                  id: 'user_1',
                  name: 'willy',
                  comment: "This is lesson 1",
                  timestamp: DateTime.now(),
                ),
                Comment(
                  id: 'user_2',
                  name: 'willy',
                  comment:
                      "Can you please explain the styling for the submit button.",
                  timestamp: DateTime.now(),
                ),
                Comment(
                  id: 'user_2',
                  name: 'willy',
                  comment:
                      "Can you please explain the styling for the submit button.",
                  timestamp: DateTime.now(),
                ),
                Comment(
                  id: 'user_2',
                  name: 'willy',
                  comment:
                      "Can you please explain the styling for the submit button.",
                  timestamp: DateTime.now(),
                ),
                Comment(
                  id: 'user_2',
                  name: 'willy',
                  comment:
                      "Can you please explain the styling for the submit button.",
                  timestamp: DateTime.now(),
                ),
                Comment(
                  id: 'user_2',
                  name: 'willy',
                  comment:
                      "Can you please explain the styling for the submit button.",
                  timestamp: DateTime.now(),
                ),
                Comment(
                  id: 'user_2',
                  name: 'willy',
                  comment:
                      "Can you please explain the styling for the submit button.",
                  timestamp: DateTime.now(),
                ),
              ],
            ),
            Lesson(
              id: 'sc_1_ls_2',
              courseId: 'cs_1',
              title: 'Understanding Widgets and Widget Tree',
              mediaUrl:
                  'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
              mediaType: MediaType.video,
              duration: 900,
              comments: [
                Comment(
                  id: 'user_1',
                  name: 'willy',
                  comment: "This is lesson 2",
                  timestamp: DateTime.now(),
                ),
              ],
            ),
            Lesson(
              id: 'sc_1_ls_3',
              courseId: 'cs_1',
              title: 'Building Your First UI with StatelessWidget',
              mediaUrl:
                  'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
              mediaType: MediaType.video,
              duration: 1000,
              comments: [
                Comment(
                  id: 'user_1',
                  name: 'willy',
                  comment: "",
                  timestamp: DateTime.now(),
                ),
              ],
            ),
          ],
        ),
        Section(
          id: 'ct_1_sc_2',
          title: '2. Building Real-World Apps',
          lessons: [
            Lesson(
              id: 'sc_2_ls_1',
              courseId: 'cs_1',
              title: 'Building a Login Page with Validation',
              mediaUrl:
                  'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4',
              mediaType: MediaType.video,
              duration: 950,
              comments: [],
            ),
            Lesson(
              id: 'sc_2_ls_2',
              courseId: 'cs_1',
              title: 'Creating a Responsive Product Listing UI',
              mediaUrl:
                  'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
              mediaType: MediaType.video,
              duration: 1100,
              comments: [],
            ),
            Lesson(
              id: 'sc_2_ls_3',
              courseId: 'cs_1',
              title: 'Implementing Navigation and Routing',
              mediaUrl:
                  'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/TearsOfSteel.mp4',
              mediaType: MediaType.video,
              duration: 1050,
              comments: [],
            ),
          ],
        ),
      ],
      reviews: [
        Review(
          id: 'user_1',
          name: 'Willy',
          comment:
              'A truly well-structured introduction to Flutter! The instructor explains everything clearly and builds up gradually.',
          rating: 1,
          timestamp: DateTime.now(),
          imageUrl: 'assets/mock/circle avatar 1.png',
        ),
        Review(
          id: 'user_2',
          name: 'Jake',
          comment:
              'Solid foundation for Flutter beginners. I especially liked how the UI components were broken down and explained.',
          rating: 1,
          timestamp: DateTime.now(),
          imageUrl: 'assets/mock/circle avatar 2.png',
        ),
        Review(
          id: 'user_3',
          name: 'Priya',
          comment:
              'Clear explanations and real-world examples. I feel confident to build my own apps now!',
          rating: 4,
          timestamp: DateTime.now(),
          imageUrl: 'assets/mock/circle avatar 3.png',
        ),
        Review(
          id: 'user_4',
          name: 'Jennifer',
          comment: 'Very nice course!',
          rating: 4,
          timestamp: DateTime.now(),
          imageUrl: 'assets/mock/rounded circle avatar 2.png',
        ),
      ],
    ),
    Course(
      id: 'cs_2',
      title: 'Flutter & Firebase',
      posterUrl: 'course_materials/course_2.jpg',
      rating: 5,
      categoryId: 'ct_2',
      instructorId: 'it_2',
      instructorName: 'Sophia Tan',
      timestamp: DateTime.now(),
      price: '59.99',
      description:
          'Take your Flutter skills to the next level with Firebase integration, authentication, cloud Firestore, and real-time apps. Build complex and secure mobile apps from scratch using modern Flutter development practices.',
      sections: [
        Section(
          id: 'ct_2_sc_1',
          title: '1. Firebase Integration',
          lessons: [
            Lesson(
              id: 'sc_1_ls_1',
              courseId: 'cs_2',
              title: 'Setting Up Firebase with Flutter',
              mediaUrl:
                  'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
              mediaType: MediaType.video,
              duration: 1000,
              comments: [],
            ),
            Lesson(
              id: 'sc_1_ls_2',
              courseId: 'cs_2',
              title: 'Implementing Email & Password Authentication',
              mediaUrl:
                  'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
              mediaType: MediaType.video,
              duration: 950,
              comments: [],
            ),
            Lesson(
              id: 'sc_1_ls_3',
              courseId: 'cs_2',
              title: 'Cloud Firestore Basics & Data Modeling',
              mediaUrl:
                  'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
              mediaType: MediaType.video,
              duration: 1100,
              comments: [],
            ),
          ],
        ),
        Section(
          id: 'ct_2_sc_2',
          title: '2. Real-Time & Secure Apps',
          lessons: [
            Lesson(
              id: 'sc_2_ls_1',
              courseId: 'cs_2',
              title: 'Realtime Chat App with Firestore Streams',
              mediaUrl:
                  'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
              mediaType: MediaType.video,
              duration: 1050,
              comments: [],
            ),
            Lesson(
              id: 'sc_2_ls_2',
              courseId: 'cs_2',
              title: 'Firestore Security Rules and Access Control',
              mediaUrl:
                  'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
              mediaType: MediaType.video,
              duration: 1200,
              comments: [],
            ),
            Lesson(
              id: 'sc_2_ls_3',
              courseId: 'cs_2',
              title: 'Deploying and Monitoring Production Apps',
              mediaUrl:
                  'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
              mediaType: MediaType.video,
              duration: 1150,
              comments: [],
            ),
          ],
        ),
      ],
      reviews: [
        Review(
          id: 'user_1',
          name: 'Willy',
          comment:
              'Loved the advanced topics and real-time examples. Firebase security section was eye-opening!',
          rating: 5,
          timestamp: DateTime.now(),
          imageUrl: 'assets/mock/circle avatar 1.png',
        ),
        Review(
          id: 'user_2',
          name: 'Jake',
          comment:
              'A comprehensive course with real app deployment techniques. Highly recommend for serious developers.',
          rating: 5,
          timestamp: DateTime.now(),
          imageUrl: 'assets/mock/circle avatar 2.png',
        ),
        Review(
          id: 'user_3',
          name: 'Priya',
          comment:
              'This course filled in all the gaps I had. Especially loved the chat app section. Great job!',
          rating: 5,
          timestamp: DateTime.now(),
          imageUrl: 'assets/mock/circle avatar 3.png',
        ),
      ],
    ),
  ];

  final _enrolledCourses = [
    // EnrolledCourse(
    //   courseId: 'cs_1',
    //   progress: 0.5,
    //   enrolledAt: DateTime(2024, 1, 1),
    // ),
    // EnrolledCourse(
    //   courseId: 'cs_2',
    //   progress: 0.8,
    //   enrolledAt: DateTime(2024, 1, 1),
    // ),
  ];

  final _completedCourses = [
    // CompletedCourse('cs_2', '', DateTime(2024, 1, 1))
  ];

  String _convertPosterUrl(String url) {
    return supabase.storage
        .from('growth-sprout-e-learning-app')
        .getPublicUrl(url);
  }

  @override
  Future<List<Course>> getAllCourses() async {
    try {
      await Future.delayed(Duration(seconds: 1));
      return _courses.map(_convertCourse).toList();
    } catch (e) {
      debugPrint('Error fetching courses: $e');
      throw Exception('Failed to fetch all courses');
    }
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
  // Future<void> getCourseUrl() async {
  //   for (var course in _courses) {
  //     String imagePath = course.posterUrl;
  //     String imageUrl = supabase.storage
  //         .from('growth-sprout-e-learning-app')
  //         .getPublicUrl(imagePath);
  //
  //   }
  // }

  @override
  Future<Course> getCourseById(String id) async {
    try {
      await Future.delayed(Duration(seconds: 1));
      final Course course = _courses.firstWhere(
        (course) => course.id == id,
        orElse: () => throw Exception('Course not found'),
      );
      return _convertCourse(course);
    } catch (e) {
      debugPrint(e.toString());
      throw Error();
    }
  }

  @override
  Future<List<Course>> getCourseListByIds(List<String> ids) async {
    try {
      await Future.delayed(Duration(seconds: 1));

      final courses = _courses
          .where((course) => ids.contains(course.id))
          .toList();
      List<Course> newCourses = [];
      for (var course in courses) {
        // final convertedPosterUrl = _convertPosterUrl(course.posterUrl);
        newCourses.add(_convertCourse(course));
      }
      return newCourses;
    } catch (e) {
      debugPrint('Error in getCourseListByIds: ${e.toString()}');
      throw Exception('Failed to get courses by IDs');
    }
  }

  @override
  Future<List<Course>> getEnrolledCourses() async {
    try {
      await Future.delayed(Duration(seconds: 1));
      final ids = _enrolledCourses.map((course) => course.courseId).toList();
      final enrolledCourses = _courses
          .where((course) => ids.contains(course.id))
          .toList();

      return enrolledCourses.map(_convertCourse).toList();
    } catch (e) {
      debugPrint('getEnrolledCourses error: ${e.toString()}');
      throw Exception('Unable to get enrolled courses');
    }
  }

  @override
  Future<List<Course>> getCompletedCourses() async {
    try {
      await Future.delayed(Duration(seconds: 1));
      final ids = _completedCourses.map((course) => course.courseId).toList();
      final completedCourses = _courses
          .where((course) => ids.contains(course.id))
          .toList();

      return completedCourses.map(_convertCourse).toList();
    } catch (e) {
      debugPrint('getEnrolledCourses error: ${e.toString()}');
      throw Exception('Unable to get enrolled courses');
    }
  }

  // Future<List<Lesson>> getLessonsByCourseId(String id) async {
  //   try {
  //     await Future.delayed(Duration(seconds: 3));
  //     final List<Lesson> lessons = _lessons
  //         .where((lesson) => lesson.id == id)
  //         .toList();
  //     return lessons;
  //   } catch (e) {
  //     debugPrint(e.toString());
  //     throw Error();
  //   }
  // }
}
