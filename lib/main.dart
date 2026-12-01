import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show Supabase;

import 'app.dart';
import 'core/config/env.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Started without env.json: show how to fix it instead of crashing.
  if (!Env.isConfigured) {
    runApp(const MissingConfigApp());
    return;
  }

  // Connect to Supabase once, before the app starts. Everywhere else the
  // client is available as Supabase.instance.client.
  await Supabase.initialize(
    url: Env.supabaseUrl,
    publishableKey: Env.supabasePublishableKey,
  );

  runApp(const TeamPulseApp());
}
