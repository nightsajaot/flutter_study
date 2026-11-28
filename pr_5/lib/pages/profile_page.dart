import 'package:flutter/material.dart';

import '../widgets/text_field.dart';
import 'gallery_page.dart';

class Account {
  const Account({
    required this.name,
    required this.email,
    required this.password,
  });

  final String name;
  final String email;
  final String password;
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, required this.account, required this.onSave});

  final Account account;
  final ValueChanged<Account> onSave;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.account.name);
  late final _email = TextEditingController(text: widget.account.email);
  final _password = TextEditingController();
  final _confirmation = TextEditingController();
  final _confirmationFocus = FocusNode();
  late String _savedPassword = widget.account.password;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirmation.dispose();
    _confirmationFocus.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    if (_password.text.isNotEmpty) {
      _savedPassword = _password.text;
    }
    _name.text = _name.text.trim();
    _email.text = _email.text.trim().toLowerCase();
    widget.onSave(
      Account(name: _name.text, email: _email.text, password: _savedPassword),
    );
    _password.clear();
    _confirmation.clear();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Профиль сохранён')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Профиль',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Открыть фотоколлекцию',
            icon: const Icon(Icons.photo_library_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => Theme(
                  data: ThemeData(
                    colorScheme: ColorScheme.fromSeed(
                      seedColor: const Color(0xFF31594B),
                    ),
                    scaffoldBackgroundColor: const Color(0xFFF5F4EE),
                  ),
                  child: const NatureGallery(),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(28, 22, 28, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(22),
                        child: Image.asset(
                          'assets/images/lake.jpg',
                          width: 152,
                          height: 152,
                          fit: BoxFit.cover,
                          semanticLabel: 'Горное озеро',
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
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
                      passwordController: _confirmation,
                      requiredField: false,
                    ),
                    CustomTextFormField(
                      type: InputFieldType.confirmPassword,
                      controller: _confirmation,
                      focusNode: _confirmationFocus,
                      passwordController: _password,
                      requiredField: false,
                      onDone: _save,
                    ),
                    const SizedBox(height: 10),
                    Center(
                      child: FilledButton(
                        onPressed: _save,
                        child: const Text('Сохранить'),
                      ),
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
