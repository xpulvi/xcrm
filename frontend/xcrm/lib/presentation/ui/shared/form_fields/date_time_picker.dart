import 'package:flutter/material.dart';

class DateTimePicker extends StatelessWidget {
  final DateTime? selectedDate;
  final TimeOfDay? selectedTime;
  final ValueChanged<DateTime> onDateChanged;
  final ValueChanged<TimeOfDay> onTimeChanged;

  const DateTimePicker({
    super.key,
    required this.selectedDate,
    required this.selectedTime,
    required this.onDateChanged,
    required this.onTimeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ListTile(
            title: Text(
              "Data: ${selectedDate != null ? _formatDate(selectedDate!) : "Seleziona"}",
            ),
            trailing: const Icon(Icons.calendar_today),
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime.now(),
                lastDate: DateTime(2100),
              );
              if (picked != null) onDateChanged(picked);
            },
          ),
        ),
        Expanded(
          child: ListTile(
            title: Text(
              "Ora: ${selectedTime != null ? selectedTime!.format(context) : "Seleziona"}",
            ),
            trailing: const Icon(Icons.access_time),
            onTap: () async {
              final picked = await showTimePicker(
                context: context,
                initialTime: TimeOfDay.now(),
              );
              if (picked != null) onTimeChanged(picked);
            },
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) => "${date.day}/${date.month}/${date.year}";
}
