import 'package:equatable/equatable.dart';

class MatchEvent extends Equatable {
  final int? time;
  final String team;
  final String type;
  final String detail;
  final String? player;
  final String? assist;

  const MatchEvent({
    this.time,
    required this.team,
    required this.type,
    required this.detail,
    this.player,
    this.assist,
  });

  @override
  List<Object?> get props => [time, team, type, detail, player];
}
