import 'package:learnify_project03/src/course/domain/entities/course.dart';
import 'package:learnify_project03/core/utils/typedefs.dart';

abstract class CourseRepo {
  const CourseRepo();

  ResultFuture<List<Course>> getCourses();

  ResultFuture<void> addCourse(Course course);
}
