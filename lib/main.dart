import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'app/dependency_injection.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  runApp(const AstroApp());
}
