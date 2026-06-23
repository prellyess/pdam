
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pdam/SPLASHSCREEN/splashscreen_view.dart';

class SplashAnimasi extends StatefulWidget {
  const SplashAnimasi({super.key});

  @override
  State<SplashAnimasi> createState() =>
      _SplashAnimasiState();
}

class _SplashAnimasiState
    extends State<SplashAnimasi>
    with TickerProviderStateMixin {

  late AnimationController
      leftCircleController;

  late AnimationController
      rightCircleController;

  late AnimationController
      centerCircleController;

  late Animation<double>
      leftAnimation;

  late Animation<double>
      rightAnimation;

  late Animation<double>
      centerScaleAnimation;

  @override
  void initState() {
    super.initState();

    // =========================
    // BULAT KIRI
    // =========================

    leftCircleController =
        AnimationController(
      vsync: this,
      duration: const Duration(
        milliseconds: 1000,
      ),
    );

    leftAnimation =
        Tween<double>(
      begin: -120,
      end: 160,
    ).animate(
      CurvedAnimation(
        parent: leftCircleController,
        curve: Curves.easeInOut,
      ),
    );

    // =========================
    // BULAT KANAN
    // =========================

    rightCircleController =
        AnimationController(
      vsync: this,
      duration: const Duration(
        milliseconds: 1000,
      ),
    );

    rightAnimation =
        Tween<double>(
      begin: 500,
      end: 160,
    ).animate(
      CurvedAnimation(
        parent: rightCircleController,
        curve: Curves.easeInOut,
      ),
    );

    // =========================
    // BULAT TENGAH MEMBESAR
    // =========================

    centerCircleController =
        AnimationController(
      vsync: this,
      duration: const Duration(
        milliseconds: 500,
      ),
    );

    centerScaleAnimation =
        Tween<double>(
      begin: 1,
      end: 25,
    ).animate(
      CurvedAnimation(
        parent: centerCircleController,
        curve: Curves.easeInExpo,
      ),
    );

    startAnimation();
  }

  Future<void> startAnimation() async {

    // BULAT MASUK
    leftCircleController.forward();
    rightCircleController.forward();

    // TUNGGU
    await Future.delayed(
      const Duration(milliseconds: 1500),
    );

    // BULAT MEMBESAR
    centerCircleController.forward();

    // TUNGGU
    await Future.delayed(
      const Duration(milliseconds: 800),
    );

    // PINDAH HALAMAN
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const SplashScreen(),
      ),
    );
  }

  @override
  void dispose() {
    leftCircleController.dispose();
    rightCircleController.dispose();
    centerCircleController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Stack(
        children: [

          // =========================
          // BULAT KIRI
          // =========================

          AnimatedBuilder(
            animation: leftAnimation,

            builder: (context, child) {
              return Positioned(
                left: leftAnimation.value,

                top:
                    MediaQuery.of(context)
                            .size
                            .height /
                        2 -
                    50,

                child: Container(
                  width: 100,
                  height: 100,

                  decoration:
                      const BoxDecoration(
                    color: Color(
                      0xff1976D2,
                    ),

                    shape: BoxShape.circle,
                  ),
                ),
              );
            },
          ),

          // =========================
          // BULAT KANAN
          // =========================

          AnimatedBuilder(
            animation: rightAnimation,

            builder: (context, child) {
              return Positioned(
                left: rightAnimation.value,

                top:
                    MediaQuery.of(context)
                            .size
                            .height /
                        2 -
                    50,

                child: Container(
                  width: 100,
                  height: 100,

                  decoration:
                      const BoxDecoration(
                    color: Color(
                      0xff1976D2,
                    ),

                    shape: BoxShape.circle,
                  ),
                ),
              );
            },
          ),

          // =========================
          // BULAT TENGAH MEMBESAR
          // =========================

          Center(
            child: AnimatedBuilder(
              animation:
                  centerScaleAnimation,

              builder:
                  (context, child) {
                return Transform.scale(
                  scale:
                      centerScaleAnimation
                          .value,

                  child: Container(
                    width: 100,
                    height: 100,

                    decoration:
                        const BoxDecoration(
                      color: Color(
                        0xff1976D2,
                      ),

                      shape:
                          BoxShape.circle,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
