import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5E5),
      body: Stack(
        children: [
          // Full-bleed BFM News / Nasi Lemak background image (White rice in woven plate)
          Positioned.fill(
            child: Image.asset(
              'assets/food/rm1_10/nasi_lemak.jpeg',
              fit: BoxFit.cover,
            ),
          ),
          // Bottom Rectangle 1 card matching exact Figma CSS
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 315,
            child: Container(
              color: const Color(0xFFFB9300).withValues(alpha: 0.70),
              child: Stack(
                children: [
                  // App description text block matching exact Figma specifications
                  Positioned(
                    top: 45, // 686px - 641px = 45px from top of card
                    left: 33, // Centered 374px block inside 440px container
                    right: 33,
                    height: 153,
                    child: Center(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Text(
                          'UNIBITE IS A MOBILE APPLICATION DESIGNED FOR UNIVERSITY STUDENTS TO EASILY FIND AFFORDABLE FOOD AROUND CAMPUS, HELPING THEM SAVE TIME, MANAGE THEIR BUDGET, AND MAKE QUICK DINING DECISIONS.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.holtwoodOneSc(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            height: 1.64, // 23px line-height / 14px size
                            letterSpacing: 0.0,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // BUTTON START & Rectangle 2 matching exact Figma specifications
                  Positioned(
                    top: 239.64, // 880.64px - 641px = 239.64px from top of card
                    left: 12,
                    right: 12,
                    height: 45.82,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () => context.go('/login'),
                        borderRadius: BorderRadius.circular(50),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(
                              alpha: 0.46,
                            ), // rgba(255, 255, 255, 0.46)
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Centered GET STARTED Text matching exact specifications
                              Text(
                                'GET STARTED',
                                style: GoogleFonts.holtwoodOneSc(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w400,
                                  height: 1.65, // 33px line-height / 20px size
                                  letterSpacing: 0.0,
                                ),
                              ),
                              // Arrow 1 matching exact Figma coordinates
                              Positioned(
                                left:
                                    297.71, // 309.71px - 12px button offset = 297.71px
                                top:
                                    22.91, // Centered vertically in 45.82px height
                                child: Transform(
                                  transform: Matrix4.identity()
                                    ..setEntry(
                                      0,
                                      1,
                                      0.01,
                                    ), // transform: matrix(1, 0.01, 0, 1, 0, 0)
                                  child: Container(
                                    width: 45.12,
                                    height: 0,
                                    decoration: const BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                          color: Color(0xFFFFFCFC),
                                          width: 2,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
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
