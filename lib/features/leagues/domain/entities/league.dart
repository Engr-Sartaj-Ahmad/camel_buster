import 'package:equatable/equatable.dart';

class League extends Equatable {
  final int id;
  final String name;
  final String country;
  final String logo;
  final int season;

  const League({
    required this.id,
    required this.name,
    required this.country,
    required this.logo,
    required this.season,
  });

  @override
  List<Object?> get props => [id, name, season];
}
