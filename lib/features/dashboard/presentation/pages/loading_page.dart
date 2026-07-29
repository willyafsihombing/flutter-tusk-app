import 'package:flutter/material.dart';
import 'package:flutter_task_app/common/widgets/splash_content.dart';
import 'package:flutter_task_app/features/dashboard/presentation/pages/dashboard_page.dart';

class LoadingPage extends StatefulWidget {
  const LoadingPage({super.key});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  @override
  void initState() {
    super.initState();
    _goToHome();
  }

  Future<void> _goToHome() async {
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const DashboardPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const SplashContent(loadingText: 'Menyiapkan dashboard anda');
  }
}
