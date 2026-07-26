import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_task_app/common/widgets/custom_button.dart';
import 'package:flutter_task_app/common/widgets/custom_dialog.dart';
import 'package:flutter_task_app/features/auth/data/repositories/auth_repository.dart';
import 'package:flutter_task_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_task_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:flutter_task_app/features/auth/presentation/bloc/bloc_state.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String _selectedRole = 'Staff';
  final _authBloc = AuthBloc(AuthRepository());

  @override
  void dispose() {
    _authBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _authBloc,
      child: Scaffold(
        appBar: AppBar(title: const Text('Buat Akun')),
        body: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthRegisterSuccess) {
              CustomDialog.showSuccess(
                context,
                'Akun berhasil dibuat, silahkan login',
              );
              Future.delayed(const Duration(milliseconds: 800), () {
                if (context.mounted) Navigator.pop(context);
              });
            }
            if (state is AuthError) {
              CustomDialog.showError(context, state.message);
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  TextField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Password (min. 6 karakter)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: _selectedRole,
                    decoration: const InputDecoration(
                      labelText: 'Role',
                      border: OutlineInputBorder(),
                    ),
                    items: ['Admin', 'Staff'].map((role) {
                      return DropdownMenuItem(value: role, child: Text(role));
                    }).toList(),
                    onChanged: (value) =>
                        setState(() => _selectedRole = value!),
                  ),
                  const SizedBox(height: 24),
                  CustomButton(
                    text: 'Daftar',
                    isLoading: state is AuthLoading,
                    onPressed: () {
                      if (_nameController.text.isEmpty ||
                          _emailController.text.isEmpty ||
                          _passwordController.text.length < 6) {
                        CustomDialog.showError(
                          context,
                          'Lengkapi semua field, password min. 6 karakter',
                        );
                        return;
                      }
                      _authBloc.add(
                        RegisterRequested(
                          _nameController.text.trim(),
                          _emailController.text.trim(),
                          _passwordController.text,
                          _selectedRole,
                        ),
                      );
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
