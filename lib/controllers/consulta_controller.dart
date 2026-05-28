import '../database/database_helper.dart';
import '../models/consulta.dart';

class ConsultaController {
  final db = DatabaseHelper.instance;

  Future<int> addConsulta(Consulta c) async => await db.insertConsulta(c);

  Future<List<Consulta>> getConsultasForPet(int petId) async => await db.getConsultasByPet(petId);

  Future<int> deleteConsulta(int id) async => await db.deleteConsulta(id);
}
