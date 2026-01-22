import 'package:learnify_project03/core/common/widgets/course_picker.dart';
import 'package:learnify_project03/core/common/widgets/info_field.dart';
import 'package:learnify_project03/core/common/widgets/reactive_button.dart';
//import 'package:learnify_project03/core/common/widgets/video_tile.dart';
import 'package:learnify_project03/core/enums/notification_enum.dart';
import 'package:learnify_project03/core/utils/core_utils.dart';
import 'package:learnify_project03/src/course/domain/entities/course.dart';
import 'package:learnify_project03/src/course/features/videos/data/models/video_model.dart';
import 'package:learnify_project03/src/course/features/videos/presentation/cubit/video_cubit.dart';
import 'package:learnify_project03/src/notifications/presentation/presentation/widgets/notification_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddVideoView extends StatefulWidget {
  const AddVideoView({super.key});

  static const routeName = '/add-video';

  @override
  State<AddVideoView> createState() => _AddVideoViewState();
}

class _AddVideoViewState extends State<AddVideoView> {
  final urlController = TextEditingController();
  final authorController = TextEditingController();
  final titleController = TextEditingController();
  final thumbnailController = TextEditingController();
  final courseController = TextEditingController();
  final courseNotifier = ValueNotifier<Course?>(null);

  final formKey = GlobalKey<FormState>();

  VideoModel? video;

  bool loading = false;
  bool showingDialog = false;

  void reset() {
    setState(() {
      urlController.clear();
      authorController.clear();
      titleController.clear();
      thumbnailController.clear();
      loading = false;
      video = null;
    });
  }

  @override
  void dispose() {
    urlController.dispose();
    authorController.dispose();
    titleController.dispose();
    thumbnailController.dispose();
    courseController.dispose();
    courseNotifier.dispose();
    super.dispose();
  }

  void createVideoFromInput() {
    // Validate form inputs and create VideoModel
    if (formKey.currentState!.validate()) {
      final url = urlController.text.trim();
      final author = authorController.text.trim();
      final title = titleController.text.trim();
      final thumbnail =
          thumbnailController.text.trim().isEmpty
              ? null
              : thumbnailController.text.trim();

      if (courseNotifier.value == null) {
        CoreUtils.showSnackBar(context, 'Please pick a course');
        return;
      }

      video = VideoModel.empty().copyWith(
        videoURL: url,
        tutor: author,
        title: title,
        thumbnail: thumbnail,
        thumbnailIsFile: false,
        courseId: courseNotifier.value!.id,
        uploadDate: DateTime.now(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return NotificationWrapper(
      onNotificationSent: () {
        Navigator.of(context).pop();
      },
      child: BlocListener<VideoCubit, VideoState>(
        listener: (context, state) {
          if (showingDialog == true) {
            Navigator.pop(context);
            showingDialog = false;
          }
          if (state is AddingVideo) {
            CoreUtils.showLoadingDialog(context);
            showingDialog = true;
          } else if (state is VideoError) {
            CoreUtils.showSnackBar(context, state.message);
          } else if (state is VideoAdded) {
            CoreUtils.showSnackBar(context, 'Video added successfully');
            CoreUtils.sendNotification(
              context,
              title: 'New ${courseNotifier.value!.title} video',
              body:
                  'A new video has been added for ${courseNotifier.value!.title}',
              category: NotificationCategory.VIDEO,
            );
          }
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(title: const Text('Add Video')),
          body: ListView(
            padding: const EdgeInsets.all(20),
            shrinkWrap: true,
            children: [
              Form(
                key: formKey,
                child: Column(
                  children: [
                    CoursePicker(
                      controller: courseController,
                      notifier: courseNotifier,
                    ),
                    const SizedBox(height: 20),
                    InfoField(
                      controller: urlController,
                      hintText: 'Enter video URL',
                      keyboardType: TextInputType.url,
                      autoFocus: true,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter video URL';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    InfoField(
                      controller: titleController,
                      labelText: 'Video Title',
                      keyboardType: TextInputType.text,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter video title';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    InfoField(
                      controller: authorController,
                      labelText: 'Tutor Name',
                      keyboardType: TextInputType.text,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter tutor name';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    InfoField(
                      controller: thumbnailController,
                      labelText: 'Thumbnail URL (optional)',
                      keyboardType: TextInputType.url,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              Center(
                child: ReactiveButton(
                  disabled: loading,
                  loading: loading,
                  text: 'Submit',
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      createVideoFromInput();
                      if (video != null) {
                        context.read<VideoCubit>().addVideo(video!);
                      }
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
