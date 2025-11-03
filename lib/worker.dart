import 'package:json/person.dart';

class Worker extends Person {
  String factory;
  Worker([super.name = '', super.age = 0, this.factory = '']);
  @override
  String get info => '${super.info}, factory:$factory';
  @override
  String get type => 'worker';
  @override
  Person clone() => Worker(name, age, factory);
  @override
  Map<String, dynamic> toJson() => super.toJson()..['factory'] = factory;
  @override
  void fromJson(Map<String, dynamic> jsonData) {
    super.fromJson(jsonData);
    factory = jsonData['factory'];
  }
}
