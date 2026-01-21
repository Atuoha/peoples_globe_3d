import 'dart:ui';
import '../constants/colors.dart';

class Person {
  final String id;
  final String name;
  final String role;
  final String imageUrl;
  final Color glowColor;

  Person({
    required this.id,
    required this.name,
    required this.role,
    required this.imageUrl,
    this.glowColor = kColorAccent,
  });
}

final List<Person> dummyPeople = List.generate(30, (index) {
  return Person(
    id: 'p_$index',
    name: 'User $index',
    role: index % 2 == 0 ? 'Engineer' : 'Designer',
    imageUrl: 'https://i.pravatar.cc/150?u=$index',
  );
});