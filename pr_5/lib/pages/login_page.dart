import 'package:flutter/material.dart';

import '../widgets/text_field.dart';
import 'profile_page.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  Account _account = const Account(
    name: 'Скворцов Вадим Владиславович',
    email: 'skvortsov@example.com',
    password: 'Vadim5+',
  );

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _openProfile(Account account) {
    FocusScope.of(context).unfocus();
    _account = account;
    _password.clear();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ProfilePage(
          account: _account,
          onSave: (account) => _account = account,
        ),
      ),
    );
  }

  void _signIn() {
    if (!_formKey.currentState!.validate()) return;

    if (_email.text.trim().toLowerCase() != _account.email ||
        _password.text != _account.password) {
      _showMessage('Неверный email или пароль');
      return;
    }
    _openProfile(_account);
  }

  Future<void> _register() async {
    final account = await Navigator.of(context)
        .push<Account>(MaterialPageRoute(builder: (_) => const RegisterPage()));
    if (!mounted || account == null) return;

    _email.text = account.email;
    _openProfile(account);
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
                      padding: const EdgeInsets.fromLTRB(28, 108, 28, 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Text(
                            'Добро пожаловать!\nВойдите в свой аккаунт\nИли создайте новый',
                            style: TextStyle(fontSize: 20),
                          ),
                          const SizedBox(height: 48),
                          CustomTextFormField(
                            type: InputFieldType.email,
                            controller: _email,
                          ),
                          CustomTextFormField(
                            type: InputFieldType.password,
                            controller: _password,
                            onDone: _signIn,
                          ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () => _showMessage(
                                'В этой версии можно зарегистрировать новый аккаунт.',
                              ),
                              child: const Text('Забыли пароль?'),
                            ),
                          ),
                          const SizedBox(height: 26),
                          Center(
                            child: FilledButton(
                              onPressed: _signIn,
                              child: const Text('Войти'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: _register,
                  child: const Text('Нет аккаунта? Зарегистрируйтесь'),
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
