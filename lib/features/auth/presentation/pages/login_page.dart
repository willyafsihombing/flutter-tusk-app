import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_task_app/common/widgets/custom_button.dart';
import 'package:flutter_task_app/common/widgets/custom_dialog.dart';
import 'package:flutter_task_app/features/auth/data/repositories/auth_repository.dart';
import 'package:flutter_task_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_task_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:flutter_task_app/features/auth/presentation/bloc/bloc_state.dart';
// import 'package:flutter_task_app/features/auth/presentation/pages/home_placeholder_page.dart';
import 'package:flutter_task_app/features/dashboard/presentation/pages/loading_page.dart';
import 'package:flutter_task_app/features/auth/presentation/pages/register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _authBloc = AuthBloc(AuthRepository());

  @override
  void dispose() {
    _authBloc.close();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _authBloc,
      child: Scaffold(
        body: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthLoginSuccess) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoadingPage()),
              );
            }
            if (state is AuthError) {
              CustomDialog.showError(context, state.message);
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.task_alt, size: 64),
                    const SizedBox(height: 16),
                    const Text(
                      'Login Tusk',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.email_outlined),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: 'Password',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.lock_outlined),
                      ),
                    ),
                    const SizedBox(height: 24),
                    CustomButton(
                      text: 'Login',
                      isLoading: state is AuthLoading,
                      onPressed: () {
                        if (_emailController.text.isEmpty ||
                            _passwordController.text.isEmpty) {
                          CustomDialog.showError(
                            context,
                            'Email dan password wajib diisi',
                          );
                          return;
                        }
                        _authBloc.add(
                          LoginRequested(
                            _emailController.text.trim(),
                            _passwordController.text,
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const RegisterPage(),
                          ),
                        );
                      },
                      child: const Text('Belum punya akun?'),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
