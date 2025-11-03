import 'package:json/person.dart';

class Student extends Person {
  double score;
  Student([super.name = '', super.age = 0, this.score = 0.0]);
  @override
  String get info => '${super.info}, score:$score';
  @override
  String get type => 'student';
  @override
  Person clone() => Student(name, age, score);
  @override
  Map<String, dynamic> toJson() => super.toJson()..['score'] = score;
  @override
  void fromJson(Map<String, dynamic> jsonData) {
    super.fromJson(jsonData);
    score = jsonData['score'];
  }
}
