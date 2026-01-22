import 'package:learnify_project03/core/usecases/usecases.dart';
import 'package:learnify_project03/core/utils/typedefs.dart';
import 'package:learnify_project03/src/notifications/domain/repos/notification_repo.dart';

class ClearAll extends FutureUsecaseWithoutParams<void> {
  const ClearAll(this._repo);

  final NotificationRepo _repo;

  @override
  ResultFuture<void> call() => _repo.clearAll();
}
