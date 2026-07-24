import 'package:injectable/injectable.dart';
import 'package:money_wise/features/income/data/income_repository.dart';
import 'package:money_wise/shared/domain/models/monthly_income.dart';

@injectable
class GetMonthlyIncomeUseCase {
  GetMonthlyIncomeUseCase(this._repository);

  final IncomeRepository _repository;

  Future<MonthlyIncome?> call(DateTime month) =>
      _repository.getForMonth(month);
}
