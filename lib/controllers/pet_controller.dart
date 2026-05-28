import '../database/database_helper.dart';
import '../models/pet.dart';

class PetController {
  final db = DatabaseHelper.instance;

  Future<List<Pet>> getAllPets() async => await db.getPets();

  Future<int> addPet(Pet pet) async => await db.insertPet(pet);

  Future<void> addSamplePets() async {
    final samplePets = [
      Pet(name: 'Luna', breed: 'SRD', ownerName: 'João', phone: '(11) 99999-0001'),
      Pet(name: 'Milo', breed: 'Vira-lata', ownerName: 'Maria', phone: '(11) 98888-0002'),
      Pet(name: 'Bella', breed: 'Poodle', ownerName: 'Ana', phone: '(11) 97777-0003'),
    ];
    for (final pet in samplePets) {
      await addPet(pet);
    }
  }

  Future<int> updatePet(Pet pet) async => await db.updatePet(pet);

  Future<int> deletePet(int id) async => await db.deletePet(id);

  Future<Pet?> getPetById(int id) async => await db.getPetById(id);
}
