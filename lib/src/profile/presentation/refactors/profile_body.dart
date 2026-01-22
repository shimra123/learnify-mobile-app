import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconly/iconly.dart';
import 'package:provider/provider.dart';
import 'package:learnify_project03/core/common/app/providers/user_provider.dart';
import 'package:learnify_project03/core/extensions/context_extension.dart';
import 'package:learnify_project03/core/services/injection_container.dart';
import 'package:learnify_project03/src/course/features/exams/presentation/views/add_exam_view.dart';
import 'package:learnify_project03/src/course/features/materials/presentation/views/add_materials_view.dart';
import 'package:learnify_project03/src/course/features/videos/presentation/views/add_video_view.dart';
import 'package:learnify_project03/src/course/presentation/cubit/course_cubit.dart';
import 'package:learnify_project03/src/course/presentation/widgets/add_course_sheet.dart';
import 'package:learnify_project03/src/notifications/presentation/cubit/notification_cubit.dart';
import 'package:learnify_project03/src/profile/presentation/widgets/admin_button.dart';
import 'package:learnify_project03/src/profile/presentation/widgets/user_info_card.dart';

class ProfileBody extends StatelessWidget {
  const ProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (_, provider, __) {
        final user = provider.user;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: UserInfoCard(
                      infoIcon: Image.asset(
                        'assets/images/0001.png',
                        height: 60,
                        width: 60,
                      ),
                      infoTitle: 'Courses',
                      infoValue: user!.enrolledCourseIds.length.toString(),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: UserInfoCard(
                      infoIcon: Image.asset(
                        'assets/images/0002.png',
                        height: 60,
                        width: 60,
                        fit: BoxFit.contain,
                      ),
                      infoTitle: 'Score',
                      infoValue: user.points.toString(),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 70),

              // Admin controls
              if (context.currentUser!.isAdmin) ...[
                Center(
                  child: Column(
                    children: [
                      AdminButton(
                        label: 'Add Course',
                        icon: IconlyLight.paper_upload,
                        onPressed: () {
                          showModalBottomSheet<void>(
                            context: context,
                            backgroundColor: Colors.white,
                            isScrollControlled: true,
                            showDragHandle: true,
                            elevation: 0,
                            useSafeArea: true,
                            builder:
                                (_) => MultiBlocProvider(
                                  providers: [
                                    BlocProvider(
                                      create: (_) => sl<CourseCubit>(),
                                    ),
                                    BlocProvider(
                                      create: (_) => sl<NotificationCubit>(),
                                    ),
                                  ],
                                  child: const AddCourseSheet(),
                                ),
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      AdminButton(
                        label: 'Add Video',
                        icon: IconlyLight.video,
                        onPressed: () {
                          Navigator.pushNamed(context, AddVideoView.routeName);
                        },
                      ),
                      const SizedBox(height: 12),
                      AdminButton(
                        label: 'Add Materials',
                        icon: IconlyLight.paper_download,
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            AddMaterialsView.routeName,
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      AdminButton(
                        label: 'Add Exam',
                        icon: IconlyLight.document,
                        onPressed: () {
                          Navigator.pushNamed(context, AddExamView.routeName);
                        },
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 40),

              // 👇 Feedback form added here
              const FeedbackForm(),
            ],
          ),
        );
      },
    );
  }
}

class FeedbackForm extends StatefulWidget {
  const FeedbackForm({super.key});

  @override
  State<FeedbackForm> createState() => _FeedbackFormState();
}

class _FeedbackFormState extends State<FeedbackForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _feedbackController = TextEditingController();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 40),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Feedback",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Form(
              key: _formKey,
              child: TextFormField(
                controller: _feedbackController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: "Share your feedback...",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  contentPadding: const EdgeInsets.all(12),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter your feedback";
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 48, // fixed height
              child: ElevatedButton(
                onPressed:
                    _isLoading
                        ? null
                        : () async {
                          if (_formKey.currentState!.validate()) {
                            setState(() => _isLoading = true);
                            try {
                              await FirebaseFirestore.instance
                                  .collection('feedback')
                                  .add({
                                    'userId': context.currentUser!.uid,
                                    'feedback': _feedbackController.text.trim(),
                                    'timestamp': FieldValue.serverTimestamp(),
                                  });

                              _feedbackController.clear();
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    "Feedback submitted successfully!",
                                  ),
                                ),
                              );
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Error: $e")),
                              );
                            } finally {
                              setState(() => _isLoading = false);
                            }
                          }
                        },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Center(
                  child:
                      _isLoading
                          ? const SizedBox(
                            height: 18,
                            width: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                          : const Text(
                            "Submit",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
