class Consulta {
  int? id;
  int petId;
  String serviceType;
  DateTime dateTime;
  String? notes;

  Consulta({this.id, required this.petId, required this.serviceType, required this.dateTime, this.notes});

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'petId': petId,
      'serviceType': serviceType,
      'dateTime': dateTime.toIso8601String(),
      'notes': notes,
    };
    if (id != null) map['id'] = id;
    return map;
  }

  factory Consulta.fromMap(Map<String, dynamic> map) {
    return Consulta(
      id: map['id'] as int?,
      petId: map['petId'] as int,
      serviceType: map['serviceType'] as String? ?? '',
      dateTime: DateTime.parse(map['dateTime'] as String),
      notes: map['notes'] as String?,
    );
  }
}
