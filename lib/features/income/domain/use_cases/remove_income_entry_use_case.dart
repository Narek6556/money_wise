import 'package:injectable/injectable.dart';
import 'package:money_wise/features/income/data/income_repository.dart';

@injectable
class RemoveIncomeEntryUseCase {
  RemoveIncomeEntryUseCase(this._repository);

  final IncomeRepository _repository;

  Future<void> call(int id) => _repository.removeEntry(id);
}
