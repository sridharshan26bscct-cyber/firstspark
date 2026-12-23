import 'package:material_ui/material_ui.dart';
import 'app.dart';
import 'core/state/settings_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settingsController = await SettingsController.load();
  runApp(FirstSparkApp(settingsController: settingsController));
}
