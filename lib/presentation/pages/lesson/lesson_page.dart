import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_spacings.dart';
import 'package:growth_sprout_e_learning_app/core/constants/app_colors.dart';
import 'package:growth_sprout_e_learning_app/core/utils/time_formatter.dart';
import 'package:growth_sprout_e_learning_app/data/course/firestore_course_repo.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/course.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/enrolled_course.dart';
import 'package:growth_sprout_e_learning_app/domain/entity/lesson.dart';
import 'package:growth_sprout_e_learning_app/feature/authentication/presentation/widgets/app_textfield.dart';
import 'package:video_player/video_player.dart';
import '../../../service_locator.dart';
import 'cubits/lesson_cubit.dart';

class LessonPage extends StatefulWidget {
  final EnrolledCourse course;

  const LessonPage({super.key, required this.course});

  @override
  State<LessonPage> createState() => _LessonPageState();
}

class _LessonPageState extends State<LessonPage> {
  Lesson? _selectedLesson;
  VideoPlayerController? _controller;
  ChewieController? _chewieController;
  final TextEditingController _commentController = TextEditingController();
  bool _hasInitializedPlayer = false;

  @override
  void initState() {
    super.initState();
  }

  Future<void> _initializePlayer(String videoUrl) async {
    _chewieController?.dispose();
    await _controller?.dispose();

    _controller = VideoPlayerController.networkUrl(Uri.parse(videoUrl));
    await _controller!.initialize();

    _chewieController = ChewieController(
      videoPlayerController: _controller!,
      autoPlay: false,
      looping: false,
    );

    setState(() {});
  }

  void _changeLesson(Lesson lesson) {
    if (_selectedLesson == lesson) return;

    setState(() {
      _selectedLesson = lesson;
    });

    _initializePlayer(lesson.mediaUrl);
  }

  @override
  void dispose() {
    _controller?.dispose();
    _chewieController?.dispose();
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          LessonCubit(sl<FirestoreCourseRepo>())
            ..getCourseFromEnrolledCourse(widget.course),

      child: BlocBuilder<LessonCubit, LessonState>(
        builder: (context, state) {
          if (state is LessonLoading) {
            return const Scaffold(
              body: Center(
                child: CircularProgressIndicator(color: AppColors.purpleAccent),
              ),
            );
          } else if (state is LessonFail) {
            return Scaffold(body: Center(child: Text(state.error)));
          } else if (state is LessonSuccess) {
            final course = state.course;

            if (_selectedLesson == null) {
              _selectedLesson = course.sections.first.lessons.first;
              if (!_hasInitializedPlayer) {
                _hasInitializedPlayer = true;
                _initializePlayer(_selectedLesson!.mediaUrl);
              }
            }

            return _buildLessonContent(course);
          } else {
            return const SizedBox();
          }
        },
      ),
    );
  }

  Widget _buildLessonContent(Course course) {
    final secondaryColor = Theme.of(context).colorScheme.secondary;
    final sections = course.sections;
    final comments = _selectedLesson?.comments ?? [];

    return DefaultTabController(
      length: 3,
      initialIndex: 0,
      child: Scaffold(
        appBar: AppBar(),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacings.lg),
              child:
                  _chewieController != null &&
                      _controller != null &&
                      _controller!.value.isInitialized
                  ? AspectRatio(
                      aspectRatio: _controller!.value.aspectRatio,
                      child: Chewie(controller: _chewieController!),
                    )
                  : Container(
                      height: 200,
                      color: secondaryColor,
                      child: const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.purpleAccent,
                        ),
                      ),
                    ),
            ),
            TabBar(
              unselectedLabelColor: secondaryColor,
              dividerColor: Colors.transparent,
              splashFactory: NoSplash.splashFactory,
              unselectedLabelStyle: Theme.of(context).textTheme.bodyLarge,
              labelStyle: TextStyle(
                fontFamily: 'Noto-Sans',
                fontSize: Theme.of(context).textTheme.bodyLarge?.fontSize ?? 16,
                fontWeight: FontWeight.normal,
              ),
              indicator: UnderlineTabIndicator(
                borderSide: BorderSide(
                  width: 3.0,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              tabs: const [
                Tab(text: 'Lessons'),
                Tab(text: 'Discussion'),
                Tab(text: 'More'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacings.lg),
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: sections.length,
                        itemBuilder: (context, sectionIndex) {
                          final section = sections[sectionIndex];
                          return ExpansionTile(
                            collapsedBackgroundColor: secondaryColor
                                .withOpacity(0.1),
                            backgroundColor: secondaryColor.withOpacity(0.1),
                            title: Text(section.title),
                            children: section.lessons.map((lesson) {
                              final isSelected = lesson == _selectedLesson;

                              return ListTile(
                                key: ValueKey(lesson.id),
                                title: Text(
                                  lesson.title,
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium!
                                      .copyWith(
                                        fontWeight: isSelected
                                            ? FontWeight.bold
                                            : FontWeight.normal,
                                        color: isSelected
                                            ? AppColors.purpleAccent
                                            : null,
                                      ),
                                ),
                                trailing: Text(
                                  formatIntSecToMinAndSec(lesson.duration),
                                  style: Theme.of(
                                    context,
                                  ).textTheme.labelMedium,
                                ),
                                onTap: () => _changeLesson(lesson),
                              );
                            }).toList(),
                          );
                        },
                      ),
                    ),
                  ),
                  comments.isNotEmpty
                      ? Column(
                          children: [
                            Expanded(
                              child: ListView.builder(
                                padding: const EdgeInsets.only(
                                  top: AppSpacings.lg,
                                ),
                                itemCount: comments.length,
                                itemBuilder: (context, index) {
                                  final comment = comments[index];
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppSpacings.lg,
                                      vertical: AppSpacings.sm,
                                    ),
                                    child: ListTile(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      tileColor: secondaryColor.withOpacity(
                                        0.1,
                                      ),
                                      title: Text(comment.name),
                                      subtitle: Text(comment.comment),
                                    ),
                                  );
                                },
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.all(AppSpacings.lg),
                              color: Theme.of(context).colorScheme.surface,
                              child: AppTextfield(
                                textEditingController: _commentController,
                                hintText: 'Add a comment',
                              ),
                            ),
                          ],
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              'assets/images/illustration/comment.svg',
                              height: 200,
                            ),
                            const SizedBox(height: AppSpacings.md),
                            const Text('no comments yet.'),
                          ],
                        ),
                  const Center(child: Text("More Content")),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
