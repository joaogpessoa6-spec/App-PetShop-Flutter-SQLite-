class Pet {
  int? id;
  String name;
  String breed;
  String ownerName;
  String phone;

  Pet({this.id, required this.name, required this.breed, required this.ownerName, required this.phone});

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'name': name,
      'breed': breed,
      'ownerName': ownerName,
      'phone': phone,
    };
    if (id != null) map['id'] = id;
    return map;
  }

  factory Pet.fromMap(Map<String, dynamic> map) {
    return Pet(
      id: map['id'] as int?,
      name: map['name'] as String? ?? '',
      breed: map['breed'] as String? ?? '',
      ownerName: map['ownerName'] as String? ?? '',
      phone: map['phone'] as String? ?? '',
    );
  }
}
