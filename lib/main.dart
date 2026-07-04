import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';
import 'package:money_wise/app.dart';
import 'package:money_wise/config/di/injection.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await configureDependencies();
  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: const App(),
    ),
  );
}
