import 'package:flutter/material.dart';

// Vista di registrazione utente (Stateful perché gestiamo stato come input e checkbox)
class UserRegisterView extends StatefulWidget {
  const UserRegisterView({super.key});

  @override
  State<UserRegisterView> createState() => _UserRegisterViewState();
}

class _UserRegisterViewState extends State<UserRegisterView> {
  // Chiave del form per validazione
  final _formKey = GlobalKey<FormState>();

  // Controller per gestire il testo inserito nei campi
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _cognomeController = TextEditingController();
  final TextEditingController _dataNascitaController = TextEditingController();
  final TextEditingController _tesseraController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Variabile booleana per lo stato della checkbox tessera valida
  bool tesseraValida = false;
  bool _obscurePassword = true; // Per mostrare/nascondere la password

  // Pulizia dei controller quando il widget viene distrutto
  @override
  void dispose() {
    _nomeController.dispose();
    _cognomeController.dispose();
    _dataNascitaController.dispose();
    _tesseraController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Metodo chiamato alla pressione del pulsante "Registrati"
  void _submitForm() {
    // Controlla se tutti i campi obbligatori sono validi
    if (_formKey.currentState!.validate()) {
      // Controlla che la tessera sportiva sia dichiarata come valida
      if (!tesseraValida) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("La tessera sportiva deve essere valida")),
        );
        return;
      }

      // Recupera i valori inseriti
      final nome = _nomeController.text;
      final cognome = _cognomeController.text;
      final dataNascita = _dataNascitaController.text;
      final tessera = _tesseraController.text;
      final email = _emailController.text;
      final password = _passwordController.text;

      // Qui puoi inviare i dati a un server o salvarli nel database locale
      print("Registrazione completata:");
      print("Nome: $nome");
      print("Cognome: $cognome");
      print("Data di nascita: $dataNascita");
      print("Tessera sportiva: $tessera");
      print("Email: $email");
      print("Password: $password");

      // Mostra conferma all’utente
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Utente registrato con successo!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Titolo dell'app bar in alto
      appBar: AppBar(title: const Text("Registrazione Utente")),

      // Contenuto del form all'interno del body
      body: Padding(
        padding: const EdgeInsets.all(16), // Spaziatura
        child: Form(
          key: _formKey, // Chiave per validazione
          child: ListView(
            children: [
              // Campo Nome
              TextFormField(
                controller: _nomeController,
                decoration: const InputDecoration(labelText: "Nome"),
                validator: (value) => value == null || value.isEmpty
                    ? 'Campo obbligatorio'
                    : null,
              ),

              // Campo Cognome
              TextFormField(
                controller: _cognomeController,
                decoration: const InputDecoration(labelText: "Cognome"),
                validator: (value) => value == null || value.isEmpty
                    ? 'Campo obbligatorio'
                    : null,
              ),

              // Campo Data di nascita
              TextFormField(
                controller: _dataNascitaController,
                decoration: const InputDecoration(
                  labelText: "Data di nascita (YYYY-MM-DD)",
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Campo obbligatorio';
                  // (eventualmente puoi aggiungere una regex qui per validare la data)
                  return null;
                },
              ),

              // Campo Tessera sportiva
              TextFormField(
                controller: _tesseraController,
                decoration: const InputDecoration(labelText: "Numero tessera sportiva"),
                validator: (value) => value == null || value.isEmpty
                    ? 'Campo obbligatorio'
                    : null,
              ),

              // Checkbox per validità tessera
              CheckboxListTile(
                title: const Text("Tessera sportiva in corso di validità"),
                value: tesseraValida,
                onChanged: (value) {
                  setState(() {
                    tesseraValida = value ?? false;
                  });
                },
              ),

              // CAMPO EMAIL
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: "Email"),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Campo obbligatorio';
                  final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                  if (!emailRegex.hasMatch(value)) return 'Inserisci un\'email valida';
                  return null;
                },
              ),

              // CAMPO PASSWORD
              TextFormField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  labelText: "Password",
                  suffixIcon: IconButton(
                    icon: Icon(
                        _obscurePassword ? Icons.visibility : Icons.visibility_off),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Campo obbligatorio';
                  if (value.length < 6) return 'Minimo 6 caratteri';
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // Bottone di invio
              ElevatedButton(
                onPressed: _submitForm,
                child: const Text("Registrati"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}