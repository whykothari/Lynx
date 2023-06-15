import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:lynx/blocs/blocs.dart';
import '/models/models.dart';
import '/repositories/repositories.dart';

part 'swipe_event.dart';
part 'swipe_state.dart';

class SwipeBloc extends Bloc<SwipeEvent, SwipeState> {
  final GroupBloc _groupBloc;
  final DatabaseRepository _databaseRepository;

  SwipeBloc({
    required GroupBloc groupBloc,
    required DatabaseRepository databaseRepository,
  })  : _groupBloc = groupBloc,
        _databaseRepository = databaseRepository,
        super(SwipeLoading()) {
    on<LoadGroups>(_onLoadGroups);
    on<UpdateHome>(_onUpdateHome);
    on<SwipeLeft>(_onSwipeLeft);
    on<SwipeRight>(_onSwipeRight);
    add(LoadGroups());
  }

  void _onLoadGroups(
    LoadGroups event,
    Emitter<SwipeState> emit,
  ) {
    if (_groupBloc.state is HasActiveGroup) {
      Group currentGroup = _groupBloc.state.props[0] as Group;
      _databaseRepository.getGroupsToSwipe(currentGroup).listen((groups) {
        print('Loading groups: $groups');
        add(UpdateHome(groups: groups));
      });
    } else {
      emit(SwipeError());
    }
  }

  void _onUpdateHome(
    UpdateHome event,
    Emitter<SwipeState> emit,
  ) {
    print('Updating Home');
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

      _databaseRepository.updateGroupSwipe(
        (_groupBloc.state.props[0] as Group).id!,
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
      Group group = _groupBloc.state.props[0] as Group;
      List<Group> groups = List.from(state.groups)..remove(event.group);

      _databaseRepository.updateGroupSwipe(
        (_groupBloc.state.props[0] as Group).id!,
        event.group.id!,
        true,
      );

      if (event.group.swipeRight!.contains(group.id!)) {
        await _databaseRepository.updateGroupMatch(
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

  // @override
  // Future<void> close() async {
  //   _authSubscription?.cancel();
  //   super.close();
  // }
}
