import 'package:learnify_project03/core/usecases/usecases.dart';
import 'package:learnify_project03/core/utils/typedefs.dart';
import 'package:learnify_project03/src/course/features/exams/domain/entities/user_exam.dart';
import 'package:learnify_project03/src/course/features/exams/domain/repos/exam_repo.dart';

class SubmitExam extends FutureUsecaseWithParams<void, UserExam> {
  const SubmitExam(this._repo);

  final ExamRepo _repo;

  @override
  ResultFuture<void> call(UserExam params) => _repo.submitExam(params);
}
