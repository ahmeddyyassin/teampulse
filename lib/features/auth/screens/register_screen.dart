import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/router/app_routes.dart';

/// Work area A (see ARCHITECTURE.md section 9).
///
/// Register screen: name, email and password. Email confirmation is off, so
/// the new user is logged in straight away and the router opens /projects.
// TODO: Implement. Placeholder only.
class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create an account')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Register (coming soon)'),
            TextButton(
              onPressed: () => context.go(AppRoutes.login),
              child: const Text('I already have an account'),
            ),
          ],
        ),
      ),
    );
  }
}
