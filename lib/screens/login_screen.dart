import 'package:flutter/material.dart';
import 'package:what_am_i_eating/services/auth_service.dart';
import 'package:what_am_i_eating/widgets/glass_widgets.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassScaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: GlassContainer(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'What Am I Eating?',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),
                const Icon(
                  Icons.restaurant_menu,
                  size: 80,
                  color: Colors.white,
                ),
                const SizedBox(height: 40),
                ElevatedButton(
                  onPressed: () async {
                    final auth = Provider.of<AuthService>(
                      context,
                      listen: false,
                    );
                    await auth.signInAnonymously();
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: Colors.white.withOpacity(0.8),
                    foregroundColor: Colors.black87,
                  ),
                  child: const Text('Start Scanning (Guest)'),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () async {
                    final auth = Provider.of<AuthService>(
                      context,
                      listen: false,
                    );
                    await auth.signInWithGoogle();
                  },
                  icon: Image.asset(
                    'assets/google_logo.png', // We'll need to handle this asset or use an Icon for now
                    height: 24,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.login),
                  ),
                  label: const Text('Sign in with Google'),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
