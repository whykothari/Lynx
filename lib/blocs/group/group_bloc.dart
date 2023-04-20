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
    on<SignOutGroup>(
      (event, emit) => emit(CreateGroupLoading()),
    );
    on<LoadGroup>(_onLoadGroup);
    //on<SignOutGroup>(_onSignOutGroup);
    on<StartCreateGroup>(_onStartCreateGroup);
    on<ContinueCreateGroup>(_onContinueCreateGroup);
    on<AddUserByPhone>(_onAddUserByPhone);
    on<CreateGroup>(_onCreateGroup);
    on<UpdateGroup>(_onUpdateGroup);
    on<DeleteGroup>(_onDeleteGroup);
  }

  void _onStartCreateGroup(
    StartCreateGroup event,
    Emitter<GroupState> emit,
  ) async {
    print("START CREATE GROUP CALLED");
    emit(CreateGroupLoaded(group: event.group));
  }

  void _onContinueCreateGroup(
    ContinueCreateGroup event,
    Emitter<GroupState> emit,
  ) async {
    emit(CreateGroupLoaded(group: event.group));
  }

  void _onAddUserByPhone(
    AddUserByPhone event,
    Emitter<GroupState> emit,
  ) async {
    await _databaseRepository
        .getUserIdByPhoneNumber(event.phoneNumber)
        .then((value) {
      if (value != null) {
        // Use copywith back to create_group.dart, find better way of appending to dynamic list
        event.group.memberIds!.add(value);
      }
    });
    emit(CreateGroupLoaded(group: event.group));
  }

  void _onUpdateGroup(
    UpdateGroup event,
    Emitter<GroupState> emit,
  ) async {
    if (state is HasActiveGroup) {
      _databaseRepository.updateGroup(event.group);
      emit(HasActiveGroup(group: event.group));
    }
  }

  // Creates the group on the database
  void _onCreateGroup(
    CreateGroup event,
    Emitter<GroupState> emit,
  ) async {
    var group = await _databaseRepository.createGroup(event.group);
    emit(HasActiveGroup(
        group: event.group.copyWith(id: group[0], chatId: group[1])));
  }

  void _onDeleteGroup(
    DeleteGroup event,
    Emitter<GroupState> emit,
  ) async {
    _databaseRepository.deleteGroup(event.group);
    emit(CreateGroupLoading());
  }

  // TODO: refactor to have event.user instead of event.userId?
  // Would eliminate costly database call where we are filtering
  // for the userId amongst all groups in the memberIds array
  void _onLoadGroup(
    LoadGroup event,
    Emitter<GroupState> emit,
  ) async {
    Group? group = await _databaseRepository.getGroupFromUserId(event.userId);
    print("LOAD GROUP: ${group?.id}");
    if (group != null) {
      emit(HasActiveGroup(group: group));
    } else {
      emit(CreateGroupLoaded(
          group: Group.empty.copyWith(memberIds: [event.userId])));
    }
  }
  // Was throwing error when declaring this way for some reason
  // Old vs new version of bloc syntax
  /*
  void _onSignOutGroup(
    SignOutGroup event,
    Emitter<GroupState> emit,
  ) async {
    emit(CreateGroupLoading());
  }*/
}
