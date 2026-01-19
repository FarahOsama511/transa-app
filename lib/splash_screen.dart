import 'dart:async';
import 'package:flutter/material.dart';
import 'app_constants.dart';
import 'transa_web_view_app.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;
  bool showText = false;
  @override
  void initState() {
    super.initState();
    _startTimer();
    Future.delayed(const Duration(milliseconds: 400), () {
      setState(() {
        showText = true;
      });
    });
  }

  void _startTimer() {
    _timer = Timer(const Duration(seconds: 2), _navigateToHome);
  }

  void _navigateToHome() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const TransaWebViewApp()),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: Stack(
          children: [
            SizedBox(
              height: double.infinity,
              width: double.infinity,
              child: Image.asset(
                AppConstants.backgroundSplash,
                fit: BoxFit.cover,
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 150,
                      width: 150,
                      child: Image.asset(AppConstants.logoApp),
                    ),
                    SizedBox(height: 15),
                    AnimatedSlide(
                      offset: showText ? Offset.zero : const Offset(0, 0.5),
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.easeOutBack,
                      child: AnimatedOpacity(
                        opacity: showText ? 1 : 0,
                        duration: const Duration(milliseconds: 600),
                        child: Text(
                          "مرحبا بكم في transa",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppConstants.primaryColor,
                            fontSize: 25,
                            fontWeight: FontWeight.w600,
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
      ),
    );
  }
}
