import 'package:flutter/material.dart';
import '../../ui/plays/create_match_form.dart';

class CreateMatchView extends StatelessWidget {
  const CreateMatchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Crea una nuova partita")),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: CreateMatchForm(),
      ),
    );
  }
}
