import 'package:flutter/material.dart';
import '../shared/form_fields/text_input_field.dart';
import '../shared/form_fields/switch_field.dart';
import '../shared/form_fields/date_time_picker.dart';

class CreateMatchForm extends StatefulWidget {
  const CreateMatchForm({super.key});

  @override
  State<CreateMatchForm> createState() => _CreateMatchFormState();
}

class _CreateMatchFormState extends State<CreateMatchForm> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final nationController = TextEditingController();
  final cityController = TextEditingController();
  final streetController = TextEditingController();
  final numberController = TextEditingController();
  final mapUrlController = TextEditingController();
  final imageUrlController = TextEditingController();
  final minPlayersController = TextEditingController();
  final maxPlayersController = TextEditingController();
  final shareLinkController = TextEditingController();
  final priceController = TextEditingController();

  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  bool isFullField = true;
  bool isPaid = false;

  @override
  void dispose() {
    for (final c in [
      nameController,
      nationController,
      cityController,
      streetController,
      numberController,
      mapUrlController,
      imageUrlController,
      minPlayersController,
      maxPlayersController,
      shareLinkController,
      priceController,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextInputField(controller: nameController, label: "Nome (opzionale)"),
          TextInputField(
            controller: nationController,
            label: "Nazione",
            required: true,
          ),
          TextInputField(
            controller: cityController,
            label: "Città",
            required: true,
          ),
          TextInputField(
            controller: streetController,
            label: "Via",
            required: true,
          ),
          TextInputField(
            controller: numberController,
            label: "Numero civico",
            required: true,
          ),
          TextInputField(
            controller: mapUrlController,
            label: "Link Google Maps",
            required: true,
          ),
          TextInputField(
            controller: imageUrlController,
            label: "URL immagine",
            required: true,
          ),
          const SizedBox(height: 8),
          DateTimePicker(
            selectedDate: selectedDate,
            selectedTime: selectedTime,
            onDateChanged: (date) => setState(() => selectedDate = date),
            onTimeChanged: (time) => setState(() => selectedTime = time),
          ),
          TextInputField(
            controller: minPlayersController,
            label: "Numero minimo giocatori",
            required: true,
            isNumber: true,
          ),
          TextInputField(
            controller: maxPlayersController,
            label: "Numero massimo giocatori (opzionale)",
            isNumber: true,
          ),
          SwitchField(
            label: "Campo intero",
            value: isFullField,
            onChanged: (val) => setState(() => isFullField = val),
          ),
          TextInputField(
            controller: shareLinkController,
            label: "Link di condivisione",
            required: true,
          ),
          SwitchField(
            label: "È a pagamento?",
            value: isPaid,
            onChanged: (val) => setState(() => isPaid = val),
          ),
          if (isPaid)
            TextInputField(
              controller: priceController,
              label: "Prezzo totale €",
              required: true,
              isNumber: true,
            ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: _submitForm,
            icon: const Icon(Icons.save),
            label: const Text("Crea partita"),
          ),
        ],
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate() &&
        selectedDate != null &&
        selectedTime != null) {
      final dateTime = DateTime(
        selectedDate!.year,
        selectedDate!.month,
        selectedDate!.day,
        selectedTime!.hour,
        selectedTime!.minute,
      );

      final newGame = {
        "name": nameController.text,
        "nation": nationController.text,
        "city": cityController.text,
        "street": streetController.text,
        "number": numberController.text,
        "mapUrl": mapUrlController.text,
        "imageUrl": imageUrlController.text,
        "dateTime": dateTime.toIso8601String(),
        "minPlayers": int.tryParse(minPlayersController.text),
        "maxPlayers": int.tryParse(maxPlayersController.text),
        "isFullField": isFullField,
        "shareLink": shareLinkController.text,
        "isPaid": isPaid,
        "price": isPaid ? double.tryParse(priceController.text) : 0.0,
      };

      debugPrint("Match creato: $newGame");

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Partita creata con successo")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Compila tutti i campi obbligatori")),
      );
    }
  }
}
