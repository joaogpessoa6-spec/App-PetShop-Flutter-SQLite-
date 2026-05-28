import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/pet.dart';
import '../models/consulta.dart';
import '../controllers/consulta_controller.dart';

class AddConsultaScreen extends StatefulWidget {
  final Pet pet;
  const AddConsultaScreen({super.key, required this.pet});

  @override
  State<AddConsultaScreen> createState() => _AddConsultaScreenState();
}

class _AddConsultaScreenState extends State<AddConsultaScreen> {
  final _formKey = GlobalKey<FormState>();
  final _serviceCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  DateTime _selected = DateTime.now();
  final ConsultaController _controller = ConsultaController();

  @override
  void dispose() {
    _serviceCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDateTime() async {
    final date = await showDatePicker(context: context, initialDate: _selected, firstDate: DateTime(2000), lastDate: DateTime(2100));
    if (date == null) return;
    final time = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(_selected));
    if (time == null) return;
    setState(() => _selected = DateTime(date.year, date.month, date.day, time.hour, time.minute));
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final c = Consulta(petId: widget.pet.id!, serviceType: _serviceCtrl.text.trim(), dateTime: _selected, notes: _notesCtrl.text.trim().isEmpty?null:_notesCtrl.text.trim());
    await _controller.addConsulta(c);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final df = DateFormat('dd/MM/yyyy HH:mm');
    return Scaffold(
      appBar: AppBar(title: const Text('Agendar Consulta')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(controller: _serviceCtrl, decoration: const InputDecoration(labelText: 'Tipo de serviço'), validator: (v)=> (v==null||v.isEmpty)?'Informe o serviço':null),
            TextFormField(controller: _notesCtrl, decoration: const InputDecoration(labelText: 'Observações')),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(child: Text('Data/Hora: ${df.format(_selected)}')),
              TextButton(onPressed: _pickDateTime, child: const Text('Escolher'))
            ]),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: _save, child: const Text('Salvar'))
          ]),
        ),
      ),
    );
  }
}
