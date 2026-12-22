import 'package:flutter/widgets.dart';

import 'src/app.dart';

/// Pass `--dart-define=FORCE_NO_MONETIZATION=true` to hide the voluntary
/// contribution flow (for screenshots or store-less test builds).
const _forceNoMonetization = bool.fromEnvironment(
  'FORCE_NO_MONETIZATION',
  defaultValue: false,
);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(GrafometriaApp(enableMonetization: !_forceNoMonetization));
}
