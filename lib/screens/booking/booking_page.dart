import 'package:flutter/material.dart';
import 'package:hire_bd/services/storage_service.dart';

/// Booking UI-only screen. Stores the booking locally in Hive.
class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  String _service = '';
  DateTime? _date;
  TimeOfDay? _time;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Post a Job')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          TextFormField(decoration: const InputDecoration(labelText: 'Service title'), onChanged: (v) => _service = v),
          const SizedBox(height: 12),
          ListTile(
            title: Text(_date == null ? 'Select date' : _date!.toLocal().toIso8601String().split('T').first),
            onTap: () async {
              final d = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 365)));
              setState(() => _date = d);
            },
          ),
          ListTile(
            title: Text(_time == null ? 'Select time' : _time!.format(context)),
            onTap: () async {
              final t = await showTimePicker(context: context, initialTime: TimeOfDay.now());
              setState(() => _time = t);
            },
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () async {
              final booking = {
                'service': _service,
                'date': _date?.toIso8601String(),
                'time': _time?.format(context),
                'createdAt': DateTime.now().toIso8601String(),
              };
              await StorageService.saveBooking(booking);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Booking saved locally')));
              Navigator.of(context).pop();
            },
            child: const Text('Confirm Booking'),
          )
        ]),
      ),
    );
  }
}
