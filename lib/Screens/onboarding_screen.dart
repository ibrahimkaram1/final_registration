import 'package:flutter/material.dart';
import 'auth_choice_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();

  final List<Map<String, String>> onboardingData = [
    {
      "image": "assets/1.jpg",
      "title": "Smart Agriculture",
      "desc":
          "Modern solutions to manage crops and improve productivity easily.",
    },
    {
      "image": "assets/13.WEBP",
      "title": "Crop Monitoring",
      "desc": "Track growth and soil condition with advanced technology.",
    },
    {
      "image": "assets/0.png",
      "title": "Harvest Efficiently",
      "desc": "Organize harvest schedules and maximize farm output.",
    },
  ];

  void goToAuthChoice() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const AuthChoiceScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: _controller,
        itemCount: onboardingData.length,
        itemBuilder: (context, index) {
          return AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              double value = 0;
              if (_controller.position.haveDimensions) {
                value = _controller.page! - index;
              }

              double parallax = value * 100;
              double scale = 1 - (value.abs() * 0.2);
              scale = scale.clamp(0.8, 1.0);

              bool isLast = index == onboardingData.length - 1;

              Widget imageWidget = Image.asset(
                onboardingData[index]["image"]!,
                fit: BoxFit.cover,
              );

              if (isLast) {
                imageWidget = Hero(tag: "onboardHero", child: imageWidget);
              }

              return Stack(
                fit: StackFit.expand,
                children: [
                  Transform.translate(
                    offset: Offset(parallax, 0),
                    child: Transform.scale(scale: scale, child: imageWidget),
                  ),

                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withOpacity(0.6),
                          Colors.black.withOpacity(0.4),
                          Colors.black.withOpacity(0.7),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),

                  Positioned(
                    top: 50,
                    right: 20,
                    child: TextButton(
                      onPressed: goToAuthChoice,
                      child: const Text(
                        "Skip",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 25,
                      vertical: 80,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Spacer(),

                        Text(
                          onboardingData[index]["title"]!,
                          style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),

                        const SizedBox(height: 15),

                        Text(
                          onboardingData[index]["desc"]!,
                          style: const TextStyle(
                            fontSize: 17,
                            height: 1.6,
                            color: Colors.white70,
                          ),
                        ),

                        const SizedBox(height: 40),

                        Align(
                          alignment: Alignment.centerRight,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 30,
                                vertical: 14,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18),
                              ),
                            ),
                            onPressed: () {
                              if (isLast) {
                                goToAuthChoice();
                              } else {
                                _controller.nextPage(
                                  duration: const Duration(milliseconds: 600),
                                  curve: Curves.easeInOut,
                                );
                              }
                            },
                            child: Text(
                              isLast ? "Start" : "Next",
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
