import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/layout/unibite_layout.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: unibiteBg,
      body: Stack(
        children: [
          // Full-bleed Nasi Lemak background image
          Positioned.fill(
            child: Image.asset(
              'assets/food/rm1_10/nasi_lemak.jpeg',
              fit: BoxFit.cover,
            ),
          ),
          // Bottom translucent orange overlay card matching Figma (18:51)
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 315,
            child: Container(
              color: const Color(0xFFFB9300).withValues(alpha: 0.70),
              padding: const EdgeInsets.fromLTRB(33, 45, 33, 28),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Center(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Text(
                          'UNIbite is a mobile application designed for university students to easily find affordable food around campus, helping them save time, manage their budget, and make quick dining decisions.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.montserrat(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            height: 1.25,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Solid blue GET STARTED pill button matching Figma (40:8)
                  SizedBox(
                    width: double.infinity,
                    height: 46,
                    child: Material(
                      color: unibiteBlue,
                      borderRadius: BorderRadius.circular(50),
                      child: InkWell(
                        onTap: () => context.go('/login'),
                        borderRadius: BorderRadius.circular(50),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'GET STARTED',
                              style: GoogleFonts.montserrat(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                height: 1.2,
                              ),
                            ),
                            const SizedBox(width: 24),
                            SvgPicture.asset(
                              'assets/icons/arrow_right.svg',
                              width: 46.62,
                              height: 22.09,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
