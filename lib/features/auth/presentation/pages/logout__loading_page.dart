import 'package:flutter/material.dart';
import 'package:flutter_task_app/features/auth/presentation/pages/login_page.dart';
import '../../../../common/widgets/splash_content.dart';
import '../../../../common/utils/token_storage.dart';

class LogoutLoadingPage extends StatefulWidget {
  const LogoutLoadingPage({super.key});

  @override
  State<LogoutLoadingPage> createState() => _LogoutLoadingPageState();
}

class _LogoutLoadingPageState extends State<LogoutLoadingPage> {
  @override
  void initState() {
    super.initState();
    _doLogout();
  }

  Future<void> _doLogout() async {
    await TokenStorage.clearToken(); // hapus token dulu

    await Future.delayed(const Duration(milliseconds: 800)); // transisi visual

    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false, // hapus semua halaman sebelumnya dari stack
    );
  }

  @override
  Widget build(BuildContext context) {
    return const SplashContent(loadingText: 'Sedang logout...');
  }
}
