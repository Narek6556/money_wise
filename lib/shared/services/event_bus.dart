import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:money_wise/shared/domain/models/expense.dart';
import 'package:rxdart/rxdart.dart';

part 'event_bus.freezed.dart';

/// Cross-feature domain events. Services emit after a successful persist;
/// other services subscribe to react without direct coupling.
@freezed
sealed class AppEvent with _$AppEvent {
  const factory AppEvent.expenseAdded(Expense expense) = ExpenseAdded;
  const factory AppEvent.expenseUpdated(Expense expense) = ExpenseUpdated;
  const factory AppEvent.expenseDeleted(int id) = ExpenseDeleted;
  const factory AppEvent.labelDeleted(int id) = LabelDeleted;
}

@singleton
class EventBus {
  final PublishSubject<AppEvent> _subject = PublishSubject();

  Stream<AppEvent> get events$ => _subject.stream;

  void emit(AppEvent event) => _subject.add(event);
}
