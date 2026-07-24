import 'package:injectable/injectable.dart';
import 'package:money_wise/features/income/data/income_repository.dart';

@injectable
class SetExpectedIncomeUseCase {
  SetExpectedIncomeUseCase(this._repository);

  final IncomeRepository _repository;

  Future<void> call(DateTime month, int amount) =>
      _repository.setExpectedIncome(month, amount);
}
