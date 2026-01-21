import 'package:people_globe/model/person.dart';

enum ItemType { earth, avatar }

class ProjectedItem {
  final ItemType type;
  final Person? person;
  final double x;
  final double y;
  final double z;
  final double scale;
  final double opacity;

  ProjectedItem({
    required this.type,
    this.person,
    required this.x,
    required this.y,
    required this.z,
    required this.scale,
    this.opacity = 1.0,
  });
}