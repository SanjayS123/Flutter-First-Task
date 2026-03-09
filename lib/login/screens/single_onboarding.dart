import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:categoryapi/login/screens/loginpage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() => currentIndex = index);
              },
              children: [
                _onboardingPage(
                  image: 'assets/images/FirstPage.png',
                  title1: 'Create Menu Items',
                  title2: 'Instantly',
                  description:
                      'Add dishes, set pricing, and organize\ncategories for smooth operations.',
                  showSkip: true,
                ),
                _onboardingPage(
                  image: 'assets/images/SecondPage.png',
                  title1: 'Set Operational &',
                  title2: 'Meal Timings',
                  description:
                      'Configure working hours and meal\nschedules to manage availability daily.',
                  showSkip: true,
                ),
                _onboardingPage(
                  image: 'assets/images/ThirdPage.png',
                  title1: 'Manage Orders with',
                  title2: 'Ease',
                  description:
                      'Track orders, update status, and deliver\nfaster service to guests.',
                  showSkip: false,
                ),
              ],
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (index) {
              return Container(
                width: 30,
                height: 6,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: index == currentIndex
                      ? const Color(0xFF009DCD)
                      : Colors.grey.shade300,
                ),
              );
            }),
          ),

          const SizedBox(height: 20),
        ],
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            if (currentIndex != 0)
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    _pageController.previousPage(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.ease,
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF009DCD),
                    side: const BorderSide(color: Color(0xFF009DCD)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  child: const Text('Previous'),
                ),
              ),

            if (currentIndex != 0) const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () async {
                  if (currentIndex < 2) {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.ease,
                    );
                  } else {
                    final prefs = await SharedPreferences.getInstance();
                    await prefs.setBool('isOnboardingDone', true);

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginPage()),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF009DCD),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                child: Text(currentIndex == 2 ? 'Get Started' : 'Next'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _onboardingPage({
    required String image,
    required String title1,
    required String title2,
    required String description,
    required bool showSkip,
  }) {
    return Column(
      children: [
        Stack(
          children: [
            Image.asset(
              image,
              height: 400,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            if (showSkip)
              Positioned(
                top: 35,
                right: 25,
                child: InkWell(
                  onTap: () {
                    _pageController.jumpToPage(2);
                  },
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white, width: 1.5),
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.transparent,
                    ),
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),

        const SizedBox(height: 30),

        Text(
          title1,
          style: GoogleFonts.poppins(fontSize: 30, fontWeight: FontWeight.bold),
        ),
        Text(
          title2,
          style: GoogleFonts.poppins(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Color(0xFF009DCD),
          ),
        ),

        const SizedBox(height: 30),

        Text(
          description,
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(fontSize: 14, color: Color(0xFF756F6F)),
        ),
      ],
    );
  }
}
