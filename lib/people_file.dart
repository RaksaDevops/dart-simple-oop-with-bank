import 'dart:io';
import 'dart:convert';
import 'package:json/person.dart';

class PeopleFile {
  static void writingFile(List<Person> people, String filename) {
    File file = File(filename);
    var jsonData = jsonEncode(people.map((per) => per.toJson()).toList());
    file.writeAsStringSync(jsonData);
  }

  static List<Person> readingFile(String filename) {
    File file = File(filename);
    if (!file.existsSync()) throw Exception("File, $filename, does not exist");
    var jsonData = file.readAsStringSync();
    List<dynamic> data = jsonDecode(jsonData);
    List<Person> people = data.map((e) => Person.fromJson(e)).toList();
    return people;
  }
}

