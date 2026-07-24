import 'package:injectable/injectable.dart';
import 'package:money_wise/features/income/data/income_repository.dart';

@injectable
class AddIncomeEntryUseCase {
  AddIncomeEntryUseCase(this._repository);

  final IncomeRepository _repository;

  Future<void> call(DateTime month, {required String source, required int amount}) =>
      _repository.addEntry(month, source: source, amount: amount);
}
