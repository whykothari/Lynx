part of 'match_bloc.dart';

abstract class MatchEvent extends Equatable {
  const MatchEvent();

  @override
  List<Object> get props => [];
}

class LoadMatches extends MatchEvent {}

class UpdateMatches extends MatchEvent {
  final List<Match> matchedGroups;

  const UpdateMatches({required this.matchedGroups});

  @override
  List<Object> get props => [matchedGroups];
}
