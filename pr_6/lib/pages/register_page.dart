import 'package:flutter/material.dart';

import '../widgets/text_field.dart';
import 'profile_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmation = TextEditingController();
  final _confirmationFocus = FocusNode();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirmation.dispose();
    _confirmationFocus.dispose();
    super.dispose();
  }

  void _register() {
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    Navigator.of(context).pop(
      Account(
        name: _name.text.trim(),
        email: _email.text.trim().toLowerCase(),
        password: _password.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Column(
              children: [
                Expanded(
                  child: Form(
                    key: _formKey,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(28, 104, 28, 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text(
                            'Регистрация',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 42),
                          CustomTextFormField(
                            type: InputFieldType.name,
                            controller: _name,
                          ),
                          CustomTextFormField(
                            type: InputFieldType.email,
                            controller: _email,
                          ),
                          CustomTextFormField(
                            type: InputFieldType.password,
                            controller: _password,
                            nextFocusNode: _confirmationFocus,
                          ),
                          CustomTextFormField(
                            type: InputFieldType.confirmPassword,
                            controller: _confirmation,
                            focusNode: _confirmationFocus,
                            passwordController: _password,
                            onDone: _register,
                          ),
                          const SizedBox(height: 24),
                          Center(
                            child: FilledButton(
                              onPressed: _register,
                              child: const Text('Зарегистрироваться'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Уже есть аккаунт? Войдите'),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
