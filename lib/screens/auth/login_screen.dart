import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/auth_provider.dart';
import 'register_screen.dart';
import '../home/home_screen.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();

    // ===== LISTEN AUTH STATE =====
    ref.listen<bool>(authProvider, (previous, next) {
      if (next == true) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
        );
      }
    });

    return Scaffold(
      extendBodyBehindAppBar: true, // ⭐ PENTING
      body: Stack(
        children: [
          // ===== BACKGROUND FULL LAYAR =====
          Positioned.fill(
            child: Image.asset(
              'assets/images/bg_icecream.png',
              fit: BoxFit.cover,
            ),
          ),

          // ===== OVERLAY PUTIH (DIPUDARKAN) =====
          Positioned.fill(
            child: Container(color: Colors.white.withOpacity(0.75)),
          ),

          // ===== CONTENT =====
          SingleChildScrollView(
            child: SizedBox(
              height: MediaQuery.of(context).size.height, // ⭐ FIX FULL HEIGHT
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 32),

                      Image.asset('assets/images/bg_regist.png', height: 160),

                      const SizedBox(height: 24),

                      // ===== TAB =====
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const RegisterScreen(),
                                ),
                              );
                            },
                            child: const Text(
                              'Create Account',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ),
                          const SizedBox(width: 32),
                          Column(
                            children: const [
                              Text(
                                'Login',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              SizedBox(height: 4),
                              SizedBox(
                                width: 30,
                                height: 2,
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: Color(0xFFBBAECA),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 32),

                      _inputField(
                        label: 'Email address',
                        controller: emailController,
                      ),

                      const SizedBox(height: 16),

                      _inputField(
                        label: 'Password',
                        controller: passwordController,
                        obscure: true,
                      ),

                      const SizedBox(height: 24),

                      // ===== LOGIN BUTTON =====
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            ref
                                .read(authProvider.notifier)
                                .login(
                                  emailController.text,
                                  passwordController.text,
                                );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFBBAECA),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: const Text(
                            'Login',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // ===== GOOGLE LOGIN =====
                      OutlinedButton.icon(
                        onPressed: () {
                          ref.read(authProvider.notifier).loginWithGoogle();
                        },
                        icon: Image.asset(
                          'assets/images/google.png',
                          height: 20,
                        ),
                        label: const Text('Login with Google'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputField({
    required String label,
    required TextEditingController controller,
    bool obscure = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
