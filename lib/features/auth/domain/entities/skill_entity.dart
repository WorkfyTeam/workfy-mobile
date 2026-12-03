import 'package:equatable/equatable.dart';

class SkillEntity extends Equatable {
  final String id;
  final String name;
  final String? category;

  const SkillEntity({
    required this.id,
    required this.name,
    this.category,
  });

  @override
  List<Object?> get props => [id, name, category];
}
