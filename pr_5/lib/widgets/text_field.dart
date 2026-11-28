import 'package:flutter/material.dart';

enum InputFieldType { name, email, password, confirmPassword }

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.type,
    this.passwordController,
    this.focusNode,
    this.nextFocusNode,
    this.requiredField = true,
    this.onDone,
  });

  final TextEditingController controller;
  final InputFieldType type;
  final TextEditingController? passwordController;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  final bool requiredField;
  final VoidCallback? onDone;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool _hidePassword = true;

  String? _validate(String? value) {
    final text = value ?? '';
    if (text.trim().isEmpty) {
      if (!widget.requiredField &&
          text.isEmpty &&
          (widget.passwordController?.text.isEmpty ?? true)) {
        return null;
      }
      return 'Поле не может быть пустым';
    }

    switch (widget.type) {
      case InputFieldType.name:
        if (!RegExp(r'^[A-Za-zА-Яа-яЁё ]+$').hasMatch(text.trim())) {
          return 'Введите только буквы и пробелы';
        }
      case InputFieldType.email:
        if (!RegExp(r'^[^\s@]+@[^\s@.]+(?:\.[^\s@.]+)+$')
            .hasMatch(text.trim())) {
          return 'Введите корректный email';
        }
      case InputFieldType.password:
        if (!RegExp(
          r'^(?=.*[A-Za-zА-Яа-яЁё])(?=.*[0-9])(?=.*[+_-])[A-Za-zА-Яа-яЁё0-9+_-]{6,}$',
        ).hasMatch(text)) {
          return 'От 6 символов: буквы, цифры и один из +, _, -';
        }
      case InputFieldType.confirmPassword:
        if (text != widget.passwordController?.text) {
          return 'Пароли не совпадают';
        }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final (label, icon) = switch (widget.type) {
      InputFieldType.name => ('ФИО', Icons.person_outline),
      InputFieldType.email => ('Email', Icons.mail_outline),
      InputFieldType.password => ('Пароль', Icons.shield_outlined),
      InputFieldType.confirmPassword => (
        'Повторите пароль',
        Icons.shield_outlined,
      ),
    };
    final isPassword =
        widget.type == InputFieldType.password ||
        widget.type == InputFieldType.confirmPassword;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: widget.controller,
        focusNode: widget.focusNode,
        validator: _validate,
        obscureText: isPassword && _hidePassword,
        autocorrect: !isPassword,
        keyboardType: widget.type == InputFieldType.email
            ? TextInputType.emailAddress
            : TextInputType.text,
        textInputAction: widget.onDone == null
            ? TextInputAction.next
            : TextInputAction.done,
        onEditingComplete:
            widget.onDone ??
            () {
              final nextField = widget.nextFocusNode;
              if (nextField == null) {
                FocusScope.of(context).nextFocus();
              } else {
                nextField.requestFocus();
              }
            },
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          suffixIcon: isPassword
              ? IconButton(
                  tooltip: _hidePassword ? 'Показать пароль' : 'Скрыть пароль',
                  icon: Icon(
                    _hidePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                  onPressed: () =>
                      setState(() => _hidePassword = !_hidePassword),
                )
              : null,
        ),
      ),
    );
  }
}
