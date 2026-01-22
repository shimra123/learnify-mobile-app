import 'package:learnify_project03/core/usecases/usecases.dart';
import 'package:learnify_project03/core/utils/typedefs.dart';
import 'package:learnify_project03/src/on_boarding/domain/repos/on_boarding_repo.dart';

class CheckIfUserIsFirstTimer extends FutureUsecaseWithoutParams<bool> {
  const CheckIfUserIsFirstTimer(this._repo);

  final OnBoardingRepo _repo;

  @override
  ResultFuture<bool> call() => _repo.checkIfUserIsFirstTimer();
}
