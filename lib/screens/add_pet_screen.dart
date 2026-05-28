import 'package:flutter/material.dart';
import '../controllers/pet_controller.dart';
import '../models/pet.dart';

class AddPetScreen extends StatefulWidget {
  final Pet? pet;
  const AddPetScreen({super.key, this.pet});

  @override
  State<AddPetScreen> createState() => _AddPetScreenState();
}

class _AddPetScreenState extends State<AddPetScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _breedCtrl = TextEditingController();
  final _ownerCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final PetController _controller = PetController();

  @override
  void initState() {
    super.initState();
    if (widget.pet != null) {
      _nameCtrl.text = widget.pet!.name;
      _breedCtrl.text = widget.pet!.breed;
      _ownerCtrl.text = widget.pet!.ownerName;
      _phoneCtrl.text = widget.pet!.phone;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _breedCtrl.dispose();
    _ownerCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final newPet = Pet(
      id: widget.pet?.id,
      name: _nameCtrl.text.trim(),
      breed: _breedCtrl.text.trim(),
      ownerName: _ownerCtrl.text.trim(),
      phone: _phoneCtrl.text.trim(),
    );

    if (widget.pet == null) {
      await _controller.addPet(newPet);
    } else {
      await _controller.updatePet(newPet);
    }

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.pet == null ? 'Cadastrar Pet' : 'Editar Pet';

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Nome'), validator: (v) => (v == null || v.isEmpty) ? 'Informe o nome' : null),
            TextFormField(controller: _breedCtrl, decoration: const InputDecoration(labelText: 'Raça'), validator: (v) => (v == null || v.isEmpty) ? 'Informe a raça' : null),
            TextFormField(controller: _ownerCtrl, decoration: const InputDecoration(labelText: 'Nome do dono'), validator: (v) => (v == null || v.isEmpty) ? 'Informe o dono' : null),
            TextFormField(controller: _phoneCtrl, decoration: const InputDecoration(labelText: 'Telefone'), validator: (v) => (v == null || v.isEmpty) ? 'Informe o telefone' : null),
            const SizedBox(height: 16),
            ElevatedButton(onPressed: _save, child: const Text('Salvar'))
          ]),
        ),
      ),
    );
  }
}
