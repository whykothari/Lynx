import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:lynx/blocs/register/register_bloc.dart';
import "package:lynx/log.dart";
import 'package:lynx/blocs/auth/auth_bloc.dart';
import 'package:lynx/models/models.dart';
import 'package:lynx/repositories/notification/notifcation_repo_factory.dart';
import 'package:lynx/repositories/repositories.dart';

part 'group_event.dart';
part 'group_state.dart';

class GroupBloc extends Bloc<GroupEvent, GroupState> {
  final UserRepository _userRepository;
  final GroupRepository _groupRepository;
  final NotificationRepository _notificationRepository;
  StreamSubscription? _authSubscription;
  StreamSubscription? _groupStreamSubscription;

  GroupBloc({
    required AuthBloc authBloc,
    required UserRepository userRepository,
    required GroupRepository groupRepository,
    required NotificationRepository notificationRepository,
  })  : _userRepository = userRepository,
        _groupRepository = groupRepository,
        _notificationRepository = notificationRepository,
        super(GroupLoading()) {
    on<LoadGroup>(_onLoadGroup);
    on<UpdateGroup>(_onUpdateGroup);
    on<UpdateUserCard>(_onUpdateUserCard);
    on<AddUserByPhone>(_onAddUserByPhone);
    on<SignOutGroup>(_onSignOutGroup);
    on<DeleteGroup>(_onDeleteGroup);

    // _authSubscription = _authBloc.stream.listen((state) {
    //   print("Group bloc: ${state.user}");
    //   if (state is AuthUserChanged && state.user != null) {
    //     print("Group bloc user changed: ${state.user!.groupId}");
    //     add(LoadGroup(groupId: state.user!.groupId));
    //   }
    // });
    _authSubscription = authBloc.stream.listen((authState) {
      if (authState.status == AuthStatus.authenticated) {
        // User is authenticated, now listen to GroupId changes
        if (authState.user != null && authState.user!.id != null) {
          _groupStreamSubscription = _groupRepository
              .getGroupIdStream(authState.user!.id!)
              .listen((groupId) => add(LoadGroup(groupId: groupId)));
        }
      } else {
        // User is not authenticated or logged out, reset GroupBloc state
        _groupStreamSubscription?.cancel();
        add(const SignOutGroup());
      }
    });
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

  // TODO: refactor to have event.groupId instead of event.userId?
  // Would eliminate costly database call where we are filtering
  // for the userId amongst all groups in the members array
  void _onLoadGroup(
    LoadGroup event,
    Emitter<GroupState> emit,
  ) async {
    logger.i("TRY LOAD GROUP: ${event.groupId}");
    if (event.groupId != null && event.groupId!.isNotEmpty) {
      Group? group = await _groupRepository.getGroup(event.groupId!).first;
      logger.i("LOAD GROUP: ${event.groupId}");
      if (group.id != null && group.id!.isNotEmpty) {
        emit(GroupLoaded(group: group));
      } else {
        emit(NoActiveGroup());
      }
    } else {
      emit(NoActiveGroup());
    }
    // else {
    //   emit(GroupLoaded(
    //       group: Group.empty.copyWith(members: [event.user.userCard()])));
    // }
  }

  void _onUpdateGroup(
    UpdateGroup event,
    Emitter<GroupState> emit,
  ) async {
    logger.i("Update group");
    if (state is GroupLoaded) {
      Group group = event.group;
      emit(GroupLoading());
      _groupRepository.updateGroup(group);
      emit(GroupLoaded(group: event.group));
    }
  }

  void _onUpdateUserCard(
    UpdateUserCard event,
    Emitter<GroupState> emit,
  ) async {
    logger.i("Update group");
    if (state is GroupLoaded) {
      User user = event.user;
      Group group = (state as GroupLoaded).group;
      group.members.removeWhere((element) => element['id'] == user.id);
      group.members.add(user.userCard());
      emit(GroupLoading());
      _groupRepository.updateGroup(group);
      emit(GroupLoaded(group: group));
    }
  }

  void _onAddUserByPhone(
    AddUserByPhone event,
    Emitter<GroupState> emit,
  ) async {
    logger.i("Add user to group by phone");
    await _userRepository.getUserByPhoneNumber(event.phoneNumber).then((value) {
      if (value != null) {
        // Use copywith back to create_group.dart, find better way of appending to dynamic list
        if (value.groupId != null && value.groupId!.isNotEmpty) {
          logger.i("${value.groupId!.isEmpty}");
          logger.i(
              "${event.phoneNumber} is  already part of a group ${value.groupId}.");
          event.scaffoldMessenger.showSnackBar(
            SnackBar(content: Text("${value.name} is already part of a group")),
          );
        } else {
          // Send invite
          try {
            _notificationRepository.createNotification(
                value,
                NotificationType.groupInvite,
                GroupInviteNotificationPayload(
                    groupId: event.group.id!,
                    groupName: event.group.name,
                    inviterId: event.inviter.id!,
                    inviterName: event.inviter.name));
          } catch (e) {
            event.scaffoldMessenger.showSnackBar(
              SnackBar(content: Text("Oops! Something went wrong.")),
            );
          }
          event.scaffoldMessenger.showSnackBar(
            SnackBar(content: Text("Invited ${value.name} to join your group")),
          );
          //_groupRepository.addMemberToGroup(event.inviter, event.group, value);
          // event.group.members!.add(value.userCard());
        }
      } else {
        event.scaffoldMessenger.showSnackBar(
          SnackBar(
              content: Text("${event.phoneNumber} has not signed up for Lynx")),
        );
        // User does not exit -> create blank user and add to group
        //_userRepository
        //    .createUser(User.empty.copyWith(phoneNumber: event.phoneNumber));
        // TODO: Add user to group, how to get user ID?
        // First add user to auth database, then use that ID and add it
        // as the ID for the user in the user database
        // ALTERNATIVE: Could just add groupID to this new user. Then when
        // he logs in, we check if that group still exists and add his ID
        // the members. Makes sense because why add him when he has never
        // even logged in / made an acc?
      }
    });
    emit(GroupLoaded(group: event.group));
  }

  void _onDeleteGroup(
    DeleteGroup event,
    Emitter<GroupState> emit,
  ) async {
    if (state is GroupLoaded) {
      logger.i("Deleting group");
      _groupRepository.deleteGroup((state as GroupLoaded).group);
      emit(GroupLoading());
      // _groupRepository.deleteGroup(event.group);
      emit(NoActiveGroup());
    } else {
      logger.i("No group to delete");
    }
  }

  void _onSignOutGroup(
    SignOutGroup event,
    Emitter<GroupState> emit,
  ) async {
    logger.i("Sign out group");
    emit(GroupLoading());
  }

  @override
  Future<void> close() async {
    _authSubscription?.cancel();
    super.close();
  }
}
