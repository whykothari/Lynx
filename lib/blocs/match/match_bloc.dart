import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:lynx/blocs/blocs.dart';

import '../../models/models.dart';
import '../../repositories/repositories.dart';

part 'match_event.dart';
part 'match_state.dart';

class MatchBloc extends Bloc<MatchEvent, MatchState> {
  final GroupBloc _groupBloc;
  final DatabaseRepository _databaseRepository;
  StreamSubscription? _databaseSubscription;

  MatchBloc({
    required GroupBloc groupBloc,
    required DatabaseRepository databaseRepository,
  })  : _groupBloc = groupBloc,
        _databaseRepository = databaseRepository,
        super(MatchLoading()) {
    on<LoadMatches>(_onLoadMatches);
    on<UpdateMatches>(_onUpdateMatches);
  }

  void _onLoadMatches(
    LoadMatches event,
    Emitter<MatchState> emit,
  ) {
    if (_groupBloc.state is HasActiveGroup) {
      Group currentGroup = (_groupBloc.state as HasActiveGroup).group;
      _databaseRepository.getMatches(currentGroup).listen((matchedGroups) {
        print('Matched Groups: $matchedGroups');
        add(UpdateMatches(matchedGroups: matchedGroups));
      });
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
    _databaseSubscription?.cancel();
    super.close();
  }
}
