import 'package:flutter/material.dart';
import '../components/interactive_globe.dart';
import '../constants/colors.dart';

class GlobeScreen extends StatefulWidget {
  const GlobeScreen({super.key});

  @override
  State<GlobeScreen> createState() => _GlobeScreenState();
}

class _GlobeScreenState extends State<GlobeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.center,
                radius: 1.5,
                colors: [kColorBackground, Colors.white],
              ),
            ),
          ),
          Positioned(
            top: 60,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Text(
                  "CONNECTIONS",
                  style: TextStyle(
                    color: kColorPrimary.withOpacity(0.6),
                    letterSpacing: 8,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "The People Globe",
                  style: TextStyle(
                    color: kColorPrimary,
                    fontSize: 32,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ],
            ),
          ),
          const Center(
            child: InteractiveGlobe(),
          ),
        ],
      ),
    );
  }
}
