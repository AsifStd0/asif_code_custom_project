import 'dart:async';

import 'package:asif_codes_custom/app/di/locator.dart';
import 'package:flutter/material.dart';

Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupLocator();
  final app = await builder();
  runApp(app);
}
