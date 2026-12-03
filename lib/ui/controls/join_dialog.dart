import 'package:flutter/material.dart';

import '../../game.dart';

class JoinDialog extends StatefulWidget {
  const JoinDialog({super.key});

  @override
  State<JoinDialog> createState() => _JoinDialogState();
}

class _JoinDialogState extends State<JoinDialog> {
  final _form = GlobalKey<FormState>();
  final _input = TextEditingController();

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _submit() {
    if (_form.currentState!.validate()) {
      Navigator.pop(context, Board.parseCode(_input.text));
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Nhập mã ván'),
      content: SizedBox(
        width: 320,
        child: Form(
          key: _form,
          child: TextFormField(
            autofocus: true,
            controller: _input,
            textCapitalization: TextCapitalization.characters,
            autocorrect: false,
            decoration: const InputDecoration(hintText: 'Ví dụ A2KM-4THQ'),
            validator: (value) => Board.parseCode(value ?? '') == null
                ? 'Nhập mã ván 8 ký tự do Captain gửi.'
                : null,
            onFieldSubmitted: (_) => _submit(),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Hủy'),
        ),
        FilledButton(onPressed: _submit, child: const Text('Mở ván')),
      ],
    );
  }
}
