import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:to_do_app/assets/app_colors.dart';
import 'package:to_do_app/assets/app_image.dart';
import 'package:to_do_app/core/navigation/routs_contact.dart';
import 'package:to_do_app/core/utils/system_bar.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  double size = 4;
  late final Timer _sizeTimer;

  @override
  void initState() {
    super.initState();
    _startSizeAnimation();
    _handleNavigationLogic();
  }

  void _startSizeAnimation() {
    _sizeTimer = Timer.periodic(const Duration(milliseconds: 200), (timer) {
      setState(() {
        size += 24;
      });
    });

    Future.delayed(const Duration(seconds: 2)).then((_) => _sizeTimer.cancel());
  }

  Future<void> _handleNavigationLogic() async {
    await Future.delayed(const Duration(seconds: 3));
    context.pushReplacementNamed(RoutsContact.main);
  }

  @override
  void dispose() {
    _sizeTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SystemBar.setOverlayStyle(); // UI ready
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      extendBody: true,
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Center(
          child: AnimatedContainer(
            duration: const Duration(seconds: 1),
            height: size,
            width: size,
            curve: Curves.linear,
            child: Image.asset(
              AppImage.logo,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 56,
        padding: const EdgeInsets.symmetric(vertical: 8),
        margin: const EdgeInsets.only(bottom: 32),
        child: Center(
          child: CupertinoActivityIndicator(color: AppColors.primary),
        ),
      ),
    );
  }
}
