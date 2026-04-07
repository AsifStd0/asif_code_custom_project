import 'package:asif_codes_custom/app/start/app.dart';
import 'package:asif_codes_custom/app/start/bootstrap.dart';

Future<void> main() async {
  await bootstrap(() => const App());
}
