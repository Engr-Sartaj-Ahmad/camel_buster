import 'package:equatable/equatable.dart';

class MatchStatistic extends Equatable {
  final String type;
  final String? homeValue;
  final String? awayValue;

  const MatchStatistic({
    required this.type,
    this.homeValue,
    this.awayValue,
  });

  @override
  List<Object?> get props => [type, homeValue, awayValue];
}
