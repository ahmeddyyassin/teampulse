import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/router/app_routes.dart';

/// Work area A (see ARCHITECTURE.md section 9).
///
/// Login screen: email and password, then Supabase logs the user in and the
/// router opens /projects automatically.
// TODO: Implement. Placeholder only.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Log in')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Log in (coming soon)'),
            TextButton(
              onPressed: () => context.go(AppRoutes.register),
              child: const Text('Create an account'),
            ),
          ],
        ),
      ),
    );
  }
}
