import 'package:learnify_project03/core/res/media_res.dart';
import 'package:equatable/equatable.dart';

class PageContent extends Equatable {
  const PageContent({
    required this.image,
    required this.title,
    required this.description,
  });

  const PageContent.first()
    : this(
        image: MediaRes.casualReading,
        title: 'Explore Our New Curriculum',
        description:
            "Welcome to “Learnify” Explore our all-new curriculum and elevate your learning experience.Start your journey today!",
      );

  const PageContent.second()
    : this(
        image: MediaRes.casualReading,
        title: 'Explore Our New Curriculum',
        description:
            "Welcome to “Learnify” Explore our all-new curriculum and elevate your learning experience.Start your journey today!",
      );

  const PageContent.third()
    : this(
        image: MediaRes.casualReading,
        title: 'Explore Our New Curriculum',
        description:
            "Welcome to “Learnify” Explore our all-new curriculum and elevate your learning experience.Start your journey today!",
      );

  final String image;
  final String title;
  final String description;

  @override
  List<Object?> get props => [image, title, description];
}
