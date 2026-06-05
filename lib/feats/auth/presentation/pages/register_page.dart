import 'package:flutter/material.dart';
import 'package:movil_transaccional/feats/auth/presentation/viewmodels/auth_viewmodel.dart';
import 'package:movil_transaccional/feats/auth/presentation/widgets/auth_action_link.dart';
import 'package:movil_transaccional/feats/auth/presentation/widgets/auth_form_card.dart';
import 'package:movil_transaccional/feats/auth/presentation/widgets/auth_header.dart';
import 'package:movil_transaccional/feats/auth/presentation/widgets/auth_message_banner.dart';
import 'package:movil_transaccional/feats/auth/presentation/widgets/auth_primary_button.dart';
import 'package:movil_transaccional/feats/auth/presentation/widgets/auth_text_field.dart';
import 'package:movil_transaccional/shared/util.dart';
import 'package:provider/provider.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit(AuthViewModel vm) async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    FocusScope.of(context).unfocus();

    await vm.register(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );

    if (!mounted) {
      return;
    }

    if (vm.status == AuthStatus.authenticated) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cuenta creada correctamente')),
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<AuthViewModel>();
    final isLoading = vm.status == AuthStatus.loading;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: Colores.authBackground(context),
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 460),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 24),
                    const AuthHeader(
                      title: 'Crear cuenta',
                      subtitle:
                          'Registra tus datos para comenzar a usar la aplicación.',
                    ),
                    const SizedBox(height: 24),
                    if (vm.status == AuthStatus.error &&
                        vm.errorMessage != null) ...[
                      AuthMessageBanner(message: vm.errorMessage!),
                      const SizedBox(height: 16),
                    ],
                    AuthFormCard(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            AuthTextField(
                              controller: _nameController,
                              labelText: 'Nombre completo',
                              hintText: 'Tu nombre',
                              enabled: !isLoading,
                              textCapitalization: TextCapitalization.words,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Ingresa tu nombre';
                                }
                                if (value.trim().length < 3) {
                                  return 'Ingresa al menos 3 caracteres';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            AuthTextField(
                              controller: _emailController,
                              labelText: 'Correo electrónico',
                              hintText: 'usuario@correo.com',
                              enabled: !isLoading,
                              keyboardType: TextInputType.emailAddress,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Ingresa tu correo';
                                }
                                if (!value.contains('@')) {
                                  return 'Ingresa un correo válido';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 16),
                            AuthTextField(
                              controller: _passwordController,
                              labelText: 'Contraseña',
                              hintText: 'Crea una contraseña segura',
                              enabled: !isLoading,
                              obscureText: _obscurePassword,
                              suffixIcon: IconButton(
                                onPressed: isLoading
                                    ? null
                                    : () {
                                        setState(() {
                                          _obscurePassword = !_obscurePassword;
                                        });
                                      },
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Ingresa tu contraseña';
                                }
                                if (value.length < 6) {
                                  return 'La contraseña debe tener al menos 6 caracteres';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 24),
                            AuthPrimaryButton(
                              label: 'Registrarme',
                              isLoading: isLoading,
                              onPressed: () => _submit(vm),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    AuthActionLink(
                      questionText: '¿Ya tienes una cuenta?',
                      actionText: 'Volver al inicio de sesión',
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
