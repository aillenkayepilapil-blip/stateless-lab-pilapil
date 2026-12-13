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
// Stateless: it builds the app from fixed config and never changes by itself.
class DirectoryApp extends StatelessWidget {
  const DirectoryApp({super.key});
  @override
  Widget build(BuildContext context) =>
      const MaterialApp(home: DirectoryScreen());
}

// Stateless: the screen shows hard-coded data, so nothing on it changes.
class DirectoryScreen extends StatelessWidget {
  const DirectoryScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Campus Directory')),
        body: ListView(
          children: [
            const SectionHeader(title: 'Students'),
            for (final s in students) StudentCard(student: s),
          ],
        ),
      );
}

// Stateless: it only displays the title it receives through its constructor.
class SectionHeader extends StatelessWidget {
  final String title;
  const SectionHeader({super.key, required this.title});
  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.primary)),
          const Divider(),
        ],
      );
}

// Stateless: it renders one Student passed in; new data means the parent rebuilds it.
class StudentCard extends StatelessWidget {
  final Student student;
  const StudentCard({super.key, required this.student});
  @override
  Widget build(BuildContext context) => Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              CircleAvatar(child: Text(student.name[0])),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(student.name,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(student.course),
                    InfoRow(icon: Icons.school, text: 'Year ${student.yearLevel}'),
                    InfoRow(icon: Icons.email, text: student.email),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
}

// Stateless: it just shows the icon and text it is given.
class InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const InfoRow({super.key, required this.icon, required this.text});
  @override
  Widget build(BuildContext context) => Row(
        children: [
          Icon(icon, size: 16),
          const SizedBox(width: 6),
          Expanded(child: Text(text)),
        ],
      );
}