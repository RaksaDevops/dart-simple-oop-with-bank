import 'package:json/people_file.dart';
import 'package:json/person.dart';
import 'package:json/student.dart';
import 'package:json/worker.dart';
void main(List<String> arguments) {
  Person.prototypes = [Person(), Student(), Worker()];
  List<Person> pers = [
    Person("Leng Nara", 29),
    Student("Chan Mom", 45, 95.5),
    Worker("Chan Keh", 33, "Sun Tech Factory"),
    Student("Van Neary", 25, 88.0),
    Worker("Um Neary", 43, "Gowang Factory"),
    Person("Vong Sothy", 22),
    Worker("Pich Raksmey", 45, "Sun Tech Factory")
  ];
  String filename = 'people.json';
  print("Writing people to file...");
  try {
    PeopleFile.writingFile(pers, filename);
    print("Successfully written to file, $filename");
  } catch (e) {
    print("Failed to write to file, $filename > $e");
  }
  print("\nReading from file...");
  List<Person> readPers = [];
  try {
    readPers = PeopleFile.readingFile(filename);
    print("Successfully read from the file, $filename");
  } catch (e) {
    print("Failed to read people from file, $filename");
    return;
  }
  if (readPers.isNotEmpty) {
    print("\nAll people read from the file, $filename");
    readPers.forEach(print);
  }
}