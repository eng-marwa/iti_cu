import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:iti_cu/core/common_widgets/app_button.dart';
import 'package:iti_cu/core/services/firebase_auth_service.dart';
import 'package:iti_cu/features/auth/presentation/screens/login_screen.dart';
import 'package:iti_cu/features/home/presentation/widgets/home_app_bar.dart';
import 'package:iti_cu/features/splash/splash_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: HomeAppBar(),
      // body: Center(
      //   child: AppButton(
      //     label: 'Test',
      //     onPressed: () {
      //       FirebaseCrashlytics.instance.crash();
      //     },
      //   ),
      // ),
    );
  }
}
