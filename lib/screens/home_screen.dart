import 'package:flutter/material.dart';
import '../controllers/pet_controller.dart';
import '../models/pet.dart';
import 'add_pet_screen.dart';
import 'pet_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PetController _controller = PetController();
  List<Pet> _pets = [];
  bool _isLoading = true;
  bool _sampleDataAdded = false;

  @override
  void initState() {
    super.initState();
    _loadPets();
  }

  Future<void> _loadPets() async {
    setState(() => _isLoading = true);
    final pets = await _controller.getAllPets();
    if (pets.isEmpty && !_sampleDataAdded) {
      await _controller.addSamplePets();
      _sampleDataAdded = true;
      final newPets = await _controller.getAllPets();
      setState(() {
        _pets = newPets;
        _isLoading = false;
      });
      return;
    }

    setState(() {
      _pets = pets;
      _isLoading = false;
    });
  }

  Future<void> _addSamplePets() async {
    await _controller.addSamplePets();
    _loadPets();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PetShop')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _pets.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.pets, size: 72, color: Colors.teal),
                        const SizedBox(height: 16),
                        const Text(
                          'Nenhum pet cadastrado ainda.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Cadastre um pet para começar o controle de consultas e histórico.',
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () async {
                            await Navigator.push(context, MaterialPageRoute(builder: (_) => const AddPetScreen()));
                            _loadPets();
                          },
                          child: const Text('Cadastrar novo pet'),
                        ),
                        const SizedBox(height: 8),
                        OutlinedButton(
                          onPressed: _addSamplePets,
                          child: const Text('Adicionar exemplo de pets'),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView.builder(
                  itemCount: _pets.length,
                  itemBuilder: (context, index) {
                    final pet = _pets[index];
                    return ListTile(
                      title: Text(pet.name),
                      subtitle: Text('${pet.breed} • ${pet.ownerName}'),
                      onTap: () async {
                        await Navigator.push(context, MaterialPageRoute(builder: (_) => PetDetailScreen(pet: pet)));
                        _loadPets();
                      },
                      onLongPress: () async {
                        final shouldDelete = await showDialog<bool>(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              title: const Text('Excluir Pet'),
                              content: const Text('Deseja remover este pet e todos os seus dados de consulta?'),
                              actions: [
                                TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
                                TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Excluir')),
                              ],
                            );
                          },
                        );
                        if (shouldDelete == true) {
                          await _controller.deletePet(pet.id!);
                          _loadPets();
                        }
                      },
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final updated = await Navigator.push(context, MaterialPageRoute(builder: (_) => const AddPetScreen()));
          if (updated == true) {
            _loadPets();
          }
        },
        icon: const Icon(Icons.add),
        label: const Text('Novo Pet'),
      ),
    );
  }
}
