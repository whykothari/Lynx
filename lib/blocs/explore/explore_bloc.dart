// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:lynx/log.dart';

import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/models/models.dart';
import 'package:lynx/repositories/repositories.dart';

part 'explore_event.dart';
part 'explore_state.dart';

class ExploreBloc extends Bloc<ExploreEvent, ExploreState> {
  final AuthBloc _authBloc;
  final ExploreRepository _exploreRepository;
  StreamSubscription? _authSubscription;
  ExploreBloc({
    required ExploreRepository exploreRepository,
    required AuthBloc authBloc,
  })  : _exploreRepository = exploreRepository,
        _authBloc = authBloc,
        super(ExploreLoading()) {
    on<LoadExplores>(_onLoadExplores);
    on<UpdateExplores>(_onUpdateExplores);

    _authSubscription = _authBloc.stream.listen((state) {
      if (state is AuthUserChanged && state.user != null) {
        add(LoadExplores());
      }
    });
  }

  Future<void> _onLoadExplores(
    LoadExplores event,
    Emitter<ExploreState> emit,
  ) async {
    if (_authBloc.state.status == AuthStatus.authenticated) {
      _exploreRepository.getExplores().listen((explores) {
        logger.i('Available Explores');
        explores.shuffle();
        add(UpdateExplores(explores: explores));
      });
    } else {
      emit(ExploreUnavailable());
    }
  }

  void _onUpdateExplores(
    UpdateExplores event,
    Emitter<ExploreState> emit,
  ) {
    if (event.explores.isEmpty) {
      emit(ExploreUnavailable());
    } else {
      emit(ExploreLoaded(explores: event.explores));
    }
  }

  @override
  Future<void> close() async {
    _authSubscription?.cancel();
    super.close();
  }
}
