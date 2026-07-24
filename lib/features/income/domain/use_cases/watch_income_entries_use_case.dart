import 'package:injectable/injectable.dart';
import 'package:money_wise/features/income/data/income_repository.dart';
import 'package:money_wise/shared/domain/models/income_entry.dart';

@injectable
class WatchIncomeEntriesUseCase {
  WatchIncomeEntriesUseCase(this._repository);

  final IncomeRepository _repository;

  Stream<List<IncomeEntry>> call(DateTime month) =>
      _repository.watchEntries(month);
}
