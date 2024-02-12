import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/log.dart';

import '../../models/models.dart';
import '../../repositories/repositories.dart';

part 'match_event.dart';
part 'match_state.dart';

class MatchBloc extends Bloc<MatchEvent, MatchState> {
  final GroupBloc _groupBloc;
  final MatchRepository _matchRepository;
  StreamSubscription? _groupSubscription;

  MatchBloc({
    required GroupBloc groupBloc,
    required MatchRepository matchRepository,
  })  : _groupBloc = groupBloc,
        _matchRepository = matchRepository,
        super(MatchLoading()) {
    on<LoadMatches>(_onLoadMatches);
    on<UpdateMatches>(_onUpdateMatches);

    _groupSubscription = _groupBloc.stream.listen((state) {
      if (state is GroupLoaded) {
        add(LoadMatches());
      }
    });
  }

  void _onLoadMatches(
    LoadMatches event,
    Emitter<MatchState> emit,
  ) {
    logger.i('Matched Groups');
    if (_groupBloc.state is GroupLoaded) {
      Group currentGroup = (_groupBloc.state as GroupLoaded).group;
      if (currentGroup.members.length < 2) {
        emit(MatchUnavailable());
        return;
      }
      _matchRepository.getMatches(currentGroup).listen((matchedGroups) {
        add(UpdateMatches(matchedGroups: matchedGroups));
      });
    } else if (_groupBloc.state is NoActiveGroup) {
      emit(MatchUnavailable());
    }
  }

  void _onUpdateMatches(
    UpdateMatches event,
    Emitter<MatchState> emit,
  ) {
    if (event.matchedGroups.isEmpty) {
      emit(MatchUnavailable());
    } else {
      emit(MatchLoaded(matches: event.matchedGroups));
    }
  }

  @override
  Future<void> close() async {
    _groupSubscription?.cancel();
    super.close();
  }
}
