import 'package:flutter/material.dart';

import './telas/app.dart';
import './settings/settings_controller.dart';
import './settings/settings_service.dart';

void main() async {
  // Garante que o Flutter está pronto antes de qualquer operação assíncrona
  WidgetsFlutterBinding.ensureInitialized();

  final settingsController = SettingsController(SettingsService());

  await settingsController.loadSettings();

  runApp(MyApp(settingsController: settingsController));
}

