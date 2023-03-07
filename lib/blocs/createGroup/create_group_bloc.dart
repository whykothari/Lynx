import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:lynx/models/models.dart';
import 'package:lynx/repositories/repositories.dart';

part 'create_group_event.dart';
part 'create_group_state.dart';

class CreateGroupBloc extends Bloc<CreateGroupEvent, CreateGroupState> {
  final DatabaseRepository _databaseRepository;

  CreateGroupBloc({
    required DatabaseRepository databaseRepository,
  })  : _databaseRepository = databaseRepository,
        super(CreateGroupLoading()) {
    on<StartCreateGroup>(_onStartCreateGroup);
    on<ContinueCreateGroup>(_onContinueCreateGroup);
    on<UpdateGroup>(_onUpdateGroup);
  }

  void _onStartCreateGroup(
    StartCreateGroup event,
    Emitter<CreateGroupState> emit,
  ) async {
    emit(CreateGroupLoaded(group: event.group));
  }

  void _onContinueCreateGroup(
    ContinueCreateGroup event,
    Emitter<CreateGroupState> emit,
  ) async {
    emit(CreateGroupLoaded(group: event.group));
  }

  void _onUpdateGroup(
    UpdateGroup event,
    Emitter<CreateGroupState> emit,
  ) async {
    if (state is CreateGroupLoaded) {
      final state = this.state as CreateGroupLoaded;
      _databaseRepository.updateGroup(event.group);
      emit(CreateGroupLoaded(group: event.group));
    }
  }
}
