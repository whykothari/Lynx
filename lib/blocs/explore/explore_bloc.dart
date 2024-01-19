// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:rxdart/rxdart.dart';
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
      emit(ExploreLoading());
      final exploresStream = _exploreRepository.getExplores();
      final advertizedExploresStream =
          _exploreRepository.getAdvertizedExplores();

      final combinedStream = Rx.combineLatest2(
        exploresStream,
        advertizedExploresStream,
        (List<Explore> explores, List<Explore> advertizedExplores) {
          explores.shuffle();
          advertizedExplores.shuffle();
          final List<Explore> combinedList = [];
          for (int i = 0, exploreIndex = 0, advertizedIndex = 0;
              exploreIndex < explores.length;
              i++) {
            if (i % 3 == 0) {
              combinedList.add(advertizedExplores[advertizedIndex]);
              advertizedIndex =
                  (advertizedIndex + 1) % advertizedExplores.length;
            } else {
              combinedList.add(explores[exploreIndex]);
              exploreIndex++;
            }
          }
          return combinedList;
        },
      );
      combinedStream.listen((exploreList) {
        add(UpdateExplores(explores: exploreList));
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
