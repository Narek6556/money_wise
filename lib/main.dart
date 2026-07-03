import 'package:flutter/widgets.dart';
import 'package:money_wise/app.dart';
import 'package:money_wise/config/di/injection.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const App());
}
