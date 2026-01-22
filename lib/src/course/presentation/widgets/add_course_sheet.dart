import 'dart:io';

import 'package:learnify_project03/core/common/widgets/titled_input_field.dart';
import 'package:learnify_project03/core/enums/notification_enum.dart';
import 'package:learnify_project03/core/utils/constants.dart';
import 'package:learnify_project03/core/utils/core_utils.dart';
import 'package:learnify_project03/src/course/data/models/course_model.dart';
import 'package:learnify_project03/src/course/features/materials/presentation/views/add_materials_view.dart';
import 'package:learnify_project03/src/course/presentation/cubit/course_cubit.dart';
import 'package:learnify_project03/src/notifications/presentation/presentation/widgets/notification_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddCourseSheet extends StatefulWidget {
  const AddCourseSheet({super.key});

  @override
  State<AddCourseSheet> createState() => _AddCourseSheetState();
}

class _AddCourseSheetState extends State<AddCourseSheet> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final imageController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  File? image;

  bool isFile = false;

  bool loading = false;

  @override
  void initState() {
    super.initState();
    imageController.addListener(() {
      if (isFile && imageController.text.trim().isEmpty) {
        image = null;
        isFile = false;
      }
    });
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    imageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return NotificationWrapper(
      onNotificationSent: () {
        if (loading) {
          Navigator.of(context).pop();
        }
        Navigator.of(context).pop();
      },
      child: BlocListener<CourseCubit, CourseState>(
        listener: (_, state) {
          if (state is CourseError) {
            CoreUtils.showSnackBar(context, state.message);
          } else if (state is AddingCourse) {
            loading = true;
            CoreUtils.showLoadingDialog(context);
          } else if (state is CourseAdded) {
            if (loading) {
              loading = false;
              Navigator.pop(context);
            }
            CoreUtils.showSnackBar(context, 'Course added successfully');
            CoreUtils.showLoadingDialog(context);
            loading = true;
            CoreUtils.sendNotification(
              context,
              title: 'New Course(${titleController.text.trim()})',
              body: 'A new course has been added',
              category: NotificationCategory.COURSE,
            );
          }
        },
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Form(
              key: formKey,
              child: ListView(
                shrinkWrap: true,
                children: [
                  const Text(
                    'Add Course',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  TitledInputField(
                    controller: titleController,
                    title: 'Course Title',
                  ),
                  const SizedBox(height: 20),
                  TitledInputField(
                    controller: descriptionController,
                    title: 'Description',
                    required: false,
                  ),
                  const SizedBox(height: 20),
                  TitledInputField(
                    controller: imageController,
                    title: 'Course Image',
                    required: false,
                    hintText: 'Enter image URL or pick from gallery',
                    hintStyle: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                    suffixIcon: IconButton(
                      onPressed: () async {
                        final image = await CoreUtils.pickImage();
                        if (image != null) {
                          isFile = true;
                          this.image = image;
                          final imageName = image.path.split('/').last;
                          imageController.text = imageName;
                        }
                      },
                      icon: const Icon(Icons.add_photo_alternate_outlined),
                    ),
                  ),

                  // 🔽 NEW BUTTON ADDED HERE
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(context, AddMaterialsView.routeName);
                    },
                    icon: const Icon(Icons.file_present),
                    label: const Text('Add Materials'),
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                        side: const BorderSide(color: Colors.black12),
                      ),
                      backgroundColor: Colors.grey[100],
                      foregroundColor: Colors.black87,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      textStyle: const TextStyle(fontSize: 16),
                    ),
                  ),

                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              final now = DateTime.now();
                              final course = CourseModel.empty().copyWith(
                                title: titleController.text.trim(),
                                description: descriptionController.text.trim(),
                                image:
                                    imageController.text.trim().isEmpty
                                        ? kDefaultAvatar
                                        : isFile
                                        ? image!.path
                                        : imageController.text.trim(),
                                createdAt: now,
                                updatedAt: now,
                                imageIsFile: isFile,
                              );
                              context.read<CourseCubit>().addCourse(course);
                            }
                          },
                          child: const Text('Add'),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cancel'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
