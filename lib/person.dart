import 'package:json/json_serializable.dart';
class Person implements JsonSerializable {
  String name;
  int age;
  Person([this.name = '', this.age = 0]);
  String get info => 'name:$name, age:$age';
  @override
  String toString() => info;
  Person clone() => Person(name, age);
  static List<Person?> prototypes = [];
  String get type => "person";
  @override
  Map<String, dynamic> toJson() => {"type": type, "name": name, "age": age};
  @override
  void fromJson(Map<String, dynamic> jsonData) {
    if (jsonData['type'] != type) throw Exception("Invalid data");
    name = jsonData['name'];
    age = jsonData['age'];
  }

  factory Person.fromJson(Map<String, dynamic> jsonData) {
    var typeText = jsonData["type"];
    Person? prototype = prototypes.firstWhere(
      (p) => p?.type == typeText,
      orElse: () => null,
    );
    if (prototype == null) throw Exception("Invalid json data to be decoded");
    var clone = prototype.clone()..fromJson(jsonData);
    return clone;
  }
}