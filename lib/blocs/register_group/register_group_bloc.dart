import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:lynx/log.dart';
import 'package:lynx/models/models.dart';
import 'package:lynx/repositories/repositories.dart';

part 'register_group_event.dart';
part 'register_group_state.dart';

class RegisterGroupBloc extends Bloc<RegisterGroupEvent, RegisterGroupState> {
  final UserRepository _userRepository;
  final GroupRepository _groupRepository;

  RegisterGroupBloc({
    required UserRepository userRepository,
    required GroupRepository groupRepository,
  })  : _userRepository = userRepository,
        _groupRepository = groupRepository,
        super(RegisterGroupLoading()) {
    on<StartGroupRegistration>(_onStartGroupRegistration);
    on<ContinueGroupRegistration>(_onContinueGroupRegistration);
    //on<AddToNewGroupByPhone>(_onAddUserByPhone);
    on<CreateNewGroup>(_onCreateNewGroup);
    // on<UpdateNewGroup>(_onUpdateNewGroup);
    // on<DeleteGroup>(_onDeleteGroup);
  }

  void _onStartGroupRegistration(
    StartGroupRegistration event,
    Emitter<RegisterGroupState> emit,
  ) async {
    logger.i("START CREATE GROUP CALLED");
    emit(RegisterGroupLoaded(group: event.group));
  }

  void _onContinueGroupRegistration(
    ContinueGroupRegistration event,
    Emitter<RegisterGroupState> emit,
  ) async {
    logger.i('CONTINUE CREATE GROUP CALLED');
    emit(RegisterGroupLoaded(group: event.group));
  }
/*
  void _onAddUserByPhone(
    AddToNewGroupByPhone event,
    Emitter<RegisterGroupState> emit,
  ) async {
    await _userRepository.getUserByPhoneNumber(event.phoneNumber).then((value) {
      if (value != null) {
        // Use copywith back to create_group.dart, find better way of appending to dynamic list
        if (value.groupId != null) {
          logger.i("${event.phoneNumber} is  already part of a group");
          event.scaffoldMessenger.showSnackBar(
            SnackBar(content: Text("${value.name} is already part of a group")),
          );
        } else {
          // _databaseRepository.addMemberToGroup(
          //     value, event.group, event.group.chatId);
          event.group.members.add(value.userCard());
        }
      } else {
        // User does not exit -> create blank user and add to group
        _userRepository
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
    emit(RegisterGroupLoaded(group: event.group));
  }*/

  // void _onUpdateNewGroup(
  //   UpdateNewGroup event,
  //   Emitter<RegisterGroupState> emit,
  // ) async {
  //   _groupRepository.updateGroup(event.group);
  //   emit(RegisterGroupLoaded(group: event.group));
  // }

  // Creates the group on the database
  void _onCreateNewGroup(
    CreateNewGroup event,
    Emitter<RegisterGroupState> emit,
  ) async {
    var group = await _groupRepository.createGroup(event.group);
    emit(GroupRegistered(
        group: event.group.copyWith(id: group[0], chatId: group[1])));
  }

  // void _onCancelCreateGroup(
  //   CancelCreateNewGroup event,
  //   Emitter<RegisterGroupState> emit,
  // ) async {
  //   _databaseRepository.deleteGroup(event.group);
  //   emit(RegisterGroupLoading());
  // }
}
