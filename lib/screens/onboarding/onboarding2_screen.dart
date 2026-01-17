import 'package:flutter/material.dart';
import 'package:scoop_ice_cream/screens/auth/register_screen.dart';
import '../../utils/onboarding_helper.dart';

class Onboarding2Screen extends StatelessWidget {
  const Onboarding2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // ===== BACKGROUND FULL =====
          Positioned.fill(
            child: Image.asset(
              'assets/images/bg_icecream.png',
              fit: BoxFit.cover,
            ),
          ),

          // ===== OVERLAY (TIDAK BLOK KLIK) =====
          Positioned.fill(
            child: IgnorePointer(
              child: Container(color: Colors.white.withOpacity(0.65)),
            ),
          ),

          // ===== CONTENT =====
          Column(
            children: [
              const Spacer(flex: 3),

              // ===== IMAGE TENGAH =====
              Image.asset(
                'assets/images/ice_cream2.png',
                height: size.height * 0.33,
              ),

              const Spacer(flex: 2),

              // ===== TITLE =====
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 28),
                child: Text(
                  'Premium Taste, Friendly Price',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // ===== DESCRIPTION =====
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 36),
                child: Text(
                  'Get your favorite scoops with great value.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ),

              const SizedBox(height: 32),

              // ===== BUTTON NEXT =====
              Padding(
                padding: const EdgeInsets.only(bottom: 40),
                child: ElevatedButton(
                  onPressed: () async {
                    await OnboardingHelper.setDone();

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const RegisterScreen()),
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFBBAECA),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 56,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Next',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
