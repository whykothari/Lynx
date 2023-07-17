import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:lynx/blocs/auth/auth_bloc.dart';
import 'package:lynx/models/models.dart';
import 'package:lynx/repositories/repositories.dart';

part 'group_event.dart';
part 'group_state.dart';

class GroupBloc extends Bloc<GroupEvent, GroupState> {
  final AuthBloc _authBloc;
  final DatabaseRepository _databaseRepository;
  StreamSubscription? _authSubscription;

  GroupBloc({
    required AuthBloc authBloc,
    required DatabaseRepository databaseRepository,
  })  : _authBloc = authBloc,
        _databaseRepository = databaseRepository,
        super(CreateGroupLoading()) {
    on<SignOutGroup>(_onSignOutGroup);
    on<LoadGroup>(_onLoadGroup);
    //on<SignOutGroup>(_onSignOutGroup);
    on<StartCreateGroup>(_onStartCreateGroup);
    on<ContinueCreateGroup>(_onContinueCreateGroup);
    on<AddUserByPhone>(_onAddUserByPhone);
    on<CreateGroup>(_onCreateGroup);
    on<UpdateGroup>(_onUpdateGroup);
    on<DeleteGroup>(_onDeleteGroup);

    _authSubscription = _authBloc.stream.listen((state) {
      print("Group bloc: ${state.user}");
      if (state.user is AuthUserChanged && state.user != null) {
        add(LoadGroup(user: state.user!));
      }
    });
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

  /*void _onAddUserByPhone(
    AddUserByPhone event,
    Emitter<GroupState> emit,
  ) async {
    await _databaseRepository
        .getUserIdByPhoneNumber(event.phoneNumber)
        .then((value) {
      if (value != null) {
        // Use copywith back to create_group.dart, find better way of appending to dynamic list
        event.group.members!.add(value);
      }
    });
    emit(CreateGroupLoaded(group: event.group));
  }*/

  void _onAddUserByPhone(
    AddUserByPhone event,
    Emitter<GroupState> emit,
  ) async {
    await _databaseRepository
        .getUserByPhoneNumber(event.phoneNumber)
        .then((value) {
      if (value != null) {
        // Use copywith back to create_group.dart, find better way of appending to dynamic list
        if (value.groupId != null) {
          print("${event.phoneNumber} is  already part of a group");
          event.scaffoldMessenger.showSnackBar(
            SnackBar(content: Text("${value.name} is already part of a group")),
          );
        } else {
          event.group.members!.add(value.userCard());
        }
      } else {
        // User does not exit -> create blank user and add to group
        _databaseRepository
            .createUser(User.empty.copyWith(phoneNumber: event.phoneNumber));
        // TODO: Add user to group, how to get user ID?
        // First add user to auth database, then use that ID and add it
        // as the ID for the user in the user database
        // ALTERNATIVE: Could just add groupID to this new user. Then when
        // he logs in, we check if that group still exists and add his ID
        // the members. Makes sense because why add him when he has never
        // even logged in / made an acc?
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
  // for the userId amongst all groups in the members array
  void _onLoadGroup(
    LoadGroup event,
    Emitter<GroupState> emit,
  ) async {
    Group? group =
        await _databaseRepository.getGroup(event.user.groupId!).first;
    print("LOAD GROUP: ${event.user.groupId}");
    if (group != null) {
      emit(HasActiveGroup(group: group));
    } else {
      emit(CreateGroupLoaded(
          group: Group.empty.copyWith(members: [event.user.userCard()])));
    }
  }

  void _onSignOutGroup(
    SignOutGroup event,
    Emitter<GroupState> emit,
  ) async {
    emit(CreateGroupLoading());
  }
}
