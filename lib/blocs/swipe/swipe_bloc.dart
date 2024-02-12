import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/log.dart';
import '/models/models.dart';
import '/repositories/repositories.dart';

part 'swipe_event.dart';
part 'swipe_state.dart';

class SwipeBloc extends Bloc<SwipeEvent, SwipeState> {
  final GroupBloc _groupBloc;
  final SwipeRepository _swipeRepository;
  final MatchRepository _matchRepository;
  StreamSubscription? _groupSubscription;

  SwipeBloc({
    required GroupBloc groupBloc,
    required SwipeRepository swipeRepository,
    required MatchRepository matchRepository,
  })  : _groupBloc = groupBloc,
        _swipeRepository = swipeRepository,
        _matchRepository = matchRepository,
        super(SwipeLoading()) {
    on<LoadGroups>(_onLoadGroups);
    on<UpdateHome>(_onUpdateHome);
    on<SwipeLeft>(_onSwipeLeft);
    on<SwipeRight>(_onSwipeRight);

    _groupSubscription = _groupBloc.stream.listen((state) {
      if (state is GroupLoaded) {
        add(LoadGroups());
      }
    });
  }

  void _onLoadGroups(
    LoadGroups event,
    Emitter<SwipeState> emit,
  ) {
    if (_groupBloc.state is GroupLoaded) {
      Group currentGroup = (_groupBloc.state as GroupLoaded).group;
      if (currentGroup.members.length < 2) {
        emit(SwipeNoGroup());
        return;
      }
      _swipeRepository.getGroupsToSwipe(currentGroup).listen((groups) {
        logger.i('Loading groups in Swipe bloc');
        add(UpdateHome(groups: groups));
      });
    } else if (_groupBloc.state is NoActiveGroup) {
      emit(SwipeNoGroup());
    }
  }

  void _onUpdateHome(
    UpdateHome event,
    Emitter<SwipeState> emit,
  ) {
    logger.i('Updating Home');
    if (event.groups!.isNotEmpty) {
      emit(SwipeLoaded(groups: event.groups!));
    } else {
      emit(SwipeError());
    }
  }

  void _onSwipeLeft(
    SwipeLeft event,
    Emitter<SwipeState> emit,
  ) {
    if (state is SwipeLoaded) {
      final state = this.state as SwipeLoaded;

      List<Group> groups = List.from(state.groups)..remove(event.group);

      _swipeRepository.updateGroupSwipe(
        ((_groupBloc.state as GroupLoaded).group).id!,
        event.group.id!,
        false,
      );

      if (groups.isNotEmpty) {
        emit(SwipeLoaded(groups: groups));
      } else {
        emit(SwipeError());
      }
    }
  }

  void _onSwipeRight(
    SwipeRight event,
    Emitter<SwipeState> emit,
  ) async {
    if (state is SwipeLoaded) {
      final state = this.state as SwipeLoaded;
      Group group = (_groupBloc.state as GroupLoaded).group;
      List<Group> groups = List.from(state.groups)..remove(event.group);

      _swipeRepository.updateGroupSwipe(
        (group).id!,
        event.group.id!,
        true,
      );

      if (event.group.swipeRight!.contains(group.id!)) {
        await _matchRepository.updateGroupMatch(
          group,
          event.group,
        );
        emit(SwipeMatched(group: event.group));
      } else if (groups.isNotEmpty) {
        emit(SwipeLoaded(groups: groups));
      } else {
        emit(SwipeError());
      }
    }
  }

  @override
  Future<void> close() async {
    _groupSubscription?.cancel();
    super.close();
  }
}
