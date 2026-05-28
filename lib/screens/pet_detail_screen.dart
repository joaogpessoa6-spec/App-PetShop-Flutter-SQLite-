import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/pet.dart';
import '../controllers/pet_controller.dart';
import '../controllers/consulta_controller.dart';
import '../models/consulta.dart';
import 'add_consulta_screen.dart';
import 'add_pet_screen.dart';

class PetDetailScreen extends StatefulWidget {
  final Pet pet;
  const PetDetailScreen({super.key, required this.pet});

  @override
  State<PetDetailScreen> createState() => _PetDetailScreenState();
}

class _PetDetailScreenState extends State<PetDetailScreen> {
  final ConsultaController _controller = ConsultaController();
  List<Consulta> _consultas = [];

  @override
  void initState() {
    super.initState();
    _loadConsultas();
  }

  Future<void> _loadConsultas() async {
    final list = await _controller.getConsultasForPet(widget.pet.id!);
    setState(() => _consultas = list);
  }

  @override
  Widget build(BuildContext context) {
    final df = DateFormat('dd/MM/yyyy HH:mm');
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.pet.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              final result = await Navigator.push<bool?>(
                context,
                MaterialPageRoute(builder: (_) => AddPetScreen(pet: widget.pet)),
              );
              if (result == true) {
                final updatedPet = await PetController().getPetById(widget.pet.id!);
                if (updatedPet != null && mounted) {
                  setState(() {
                    widget.pet.name = updatedPet.name;
                    widget.pet.breed = updatedPet.breed;
                    widget.pet.ownerName = updatedPet.ownerName;
                    widget.pet.phone = updatedPet.phone;
                  });
                }
                _loadConsultas();
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              final shouldDelete = await showDialog<bool>(
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: const Text('Excluir Pet'),
                    content: const Text('Deseja excluir este pet e todas as suas consultas?'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
                      TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Excluir')),
                    ],
                  );
                },
              );
              if (shouldDelete == true) {
                await PetController().deletePet(widget.pet.id!);
                if (mounted) Navigator.pop(context);
              }
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Raça: ${widget.pet.breed}'),
          Text('Dono: ${widget.pet.ownerName}'),
          Text('Telefone: ${widget.pet.phone}'),
          const SizedBox(height: 12),
          const Text('Histórico de Consultas', style: TextStyle(fontWeight: FontWeight.bold)),
          Expanded(
            child: ListView.builder(
              itemCount: _consultas.length,
              itemBuilder: (context, index) {
                final c = _consultas[index];
                return ListTile(
                  title: Text(c.serviceType),
                  subtitle: Text('${df.format(c.dateTime)}${c.notes != null ? ' • ${c.notes}' : ''}'),
                );
              },
            ),
          )
        ]),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(context, MaterialPageRoute(builder: (_) => AddConsultaScreen(pet: widget.pet)));
          _loadConsultas();
        },
        child: const Icon(Icons.calendar_today),
      ),
    );
  }
}
