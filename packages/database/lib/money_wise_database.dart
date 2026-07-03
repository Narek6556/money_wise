/// Public API of the MoneyWise database package.
///
/// The main app depends only on this barrel — never on `package:drift` directly.
/// Drift table classes and companions are intentionally NOT exported: the app
/// works with the [AppDatabase], the DAOs, and the `*Row` Freezed models.
library;

export 'src/app_database.dart' show AppDatabase;
export 'src/daos/expenses_dao.dart';
export 'src/daos/income_dao.dart';
export 'src/daos/labels_dao.dart';
export 'src/models/expense_row.dart';
export 'src/models/income_entry_row.dart';
export 'src/models/label_row.dart';
export 'src/models/monthly_income_row.dart';
