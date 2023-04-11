import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:lynx/models/models.dart';
import 'package:lynx/repositories/repositories.dart';

part 'group_event.dart';
part 'group_state.dart';

class GroupBloc extends Bloc<GroupEvent, GroupState> {
  final DatabaseRepository _databaseRepository;

  GroupBloc({
    required DatabaseRepository databaseRepository,
  })  : _databaseRepository = databaseRepository,
        super(CreateGroupLoading()) {
    on<StartCreateGroup>(_onStartCreateGroup);
    on<ContinueCreateGroup>(_onContinueCreateGroup);
    on<UpdateGroup>(_onUpdateGroup);
  }

  void _onStartCreateGroup(
    StartCreateGroup event,
    Emitter<GroupState> emit,
  ) async {
    emit(CreateGroupLoaded(group: event.group));
  }

  void _onContinueCreateGroup(
    ContinueCreateGroup event,
    Emitter<GroupState> emit,
  ) async {
    emit(CreateGroupLoaded(group: event.group));
  }

  void _onUpdateGroup(
    UpdateGroup event,
    Emitter<GroupState> emit,
  ) async {
    if (state is CreateGroupLoaded) {
      final state = this.state as CreateGroupLoaded;
      _databaseRepository.updateGroup(event.group);
      emit(CreateGroupLoaded(group: event.group));
    }
  }
}
