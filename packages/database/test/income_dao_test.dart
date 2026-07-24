import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:money_wise_database/money_wise_database.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase.forTesting(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('watchEntriesForMonth is empty when no monthly_income row exists', () async {
    final entries = await db.incomeDao.watchEntriesForMonth(2026, 7).first;
    expect(entries, isEmpty);
  });

  test('addEntry creates a monthly_income row on demand and is retrievable', () async {
    final id1 = await db.incomeDao.addEntry(
      year: 2026,
      month: 7,
      amount: 650000,
      source: 'Salary',
      date: DateTime(2026, 7, 1),
    );
    final id2 = await db.incomeDao.addEntry(
      year: 2026,
      month: 7,
      amount: 70000,
      source: 'Freelance',
      date: DateTime(2026, 7, 5),
    );

    final entries = await db.incomeDao.watchEntriesForMonth(2026, 7).first;
    expect(entries, hasLength(2));
    expect(entries.map((e) => e.id), containsAll([id1, id2]));
    expect(
      entries.map((e) => e.amount).toSet(),
      {650000, 70000},
    );

    // Exactly one monthly_income row backs both entries.
    final monthlyIncome = await db.incomeDao.getForMonth(2026, 7);
    expect(monthlyIncome, isNotNull);
    expect(monthlyIncome!.expectedIncome, 0);
  });

  test('upsertExpectedIncome reuses the row created by addEntry', () async {
    await db.incomeDao.addEntry(
      year: 2026,
      month: 7,
      amount: 650000,
      source: 'Salary',
      date: DateTime(2026, 7, 1),
    );
    final beforeId = (await db.incomeDao.getForMonth(2026, 7))!.id;

    await db.incomeDao.upsertExpectedIncome(2026, 7, 500000);

    final after = await db.incomeDao.getForMonth(2026, 7);
    expect(after!.id, beforeId);
    expect(after.expectedIncome, 500000);
  });

  test('deleteEntry removes only the targeted entry', () async {
    final id1 = await db.incomeDao.addEntry(
      year: 2026,
      month: 7,
      amount: 650000,
      source: 'Salary',
      date: DateTime(2026, 7, 1),
    );
    final id2 = await db.incomeDao.addEntry(
      year: 2026,
      month: 7,
      amount: 70000,
      source: 'Freelance',
      date: DateTime(2026, 7, 5),
    );

    await db.incomeDao.deleteEntry(id1);

    final entries = await db.incomeDao.watchEntriesForMonth(2026, 7).first;
    expect(entries, hasLength(1));
    expect(entries.single.id, id2);
  });

  test('entries are scoped to their month', () async {
    await db.incomeDao.addEntry(
      year: 2026,
      month: 7,
      amount: 650000,
      source: 'Salary',
      date: DateTime(2026, 7, 1),
    );

    final august = await db.incomeDao.watchEntriesForMonth(2026, 8).first;
    expect(august, isEmpty);
  });
}
