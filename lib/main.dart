import 'package:flutter/material.dart';

void main() => runApp(const DirectoryApp());

class Student {
  final String name, course, email;
  final int yearLevel;
  const Student({required this.name, required this.course,
      required this.yearLevel, required this.email});
}
