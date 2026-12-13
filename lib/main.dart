import 'package:flutter/material.dart';

void main() => runApp(const DirectoryApp());

class Student {
  final String name, course, email;
  final int yearLevel;
  const Student({required this.name, required this.course,
      required this.yearLevel, required this.email});
}

const List<Student> students = [
  Student(name: 'Marsha Rosenhart', course: 'BS Nursing', yearLevel: 3, email: 'marsha.rosenhart@spdm.edu'),
  Student(name: 'Maria Von Winterhal', course: 'BS Nutrition', yearLevel: 2, email: 'maria.vonwinterhal@spdm.edu'),
  Student(name: 'Carlota Lopz Rivera', course: 'BS Criminology', yearLevel: 4, email: 'carlota.lopez@spdm.edu'),
  Student(name: 'Evelyn Jane Thomas Harry Henry', course: 'BS Chemistry Engineering', yearLevel: 1, email: 'evelyn.jane@spdm.edu'),
  Student(name: 'Adler Hoffman', course: 'BS Information Technology', yearLevel: 2, email: 'adler.hoffman@spdm.edu'),
  Student(name: 'Aderyn Tywyll', course: 'BS Business Administration', yearLevel: 3, email: 'aderyn.tywyll@spdm.edu'),
  Student(name: "Marguerite MArtin", course: "BS Computer Science", yearLevel: 2, email: "marguerite.martin@spdm.edu")
];

// Stateless: it builds the app from fixed config and never changes by itself.
class DirectoryApp extends StatelessWidget {
  const DirectoryApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        home: Scaffold(
          body: Center(child: Text('${students.length} students loaded')),
        ),
      );
}