import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lynx/log.dart';

import 'package:lynx/models/models.dart';
import 'package:lynx/repositories/repositories.dart';

import '../auth/auth_bloc.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final AuthBloc _authBloc;
  final UserRepository _userRepository;
  final StorageRepository _storageRepository;
  StreamSubscription? _authSubscription;

  ProfileBloc({
    required AuthBloc authBloc,
    required UserRepository userRepository,
    required StorageRepository storageRepository,
  })  : _authBloc = authBloc,
        _userRepository = userRepository,
        _storageRepository = storageRepository,
        super(ProfileLoading()) {
    on<LoadProfile>(_onLoadProfile);
    on<EditProfile>(_onEditProfile);
    on<UpdateUserProfilePicture>(_onUpdateUserProfilePicture);
    on<SaveProfile>(_onSaveProfile);
    on<UpdateUserProfile>(_onUpdateUserProfile);

    _authSubscription = _authBloc.stream.listen((state) {
      if (state is AuthUserChanged && state.user != null) {
        logger.i("Profile bloc user changed");
        add(LoadProfile(userId: state.authUser!.uid));
      }
    });
  }

  void _onLoadProfile(
    LoadProfile event,
    Emitter<ProfileState> emit,
  ) async {
    logger.i("Profile bloc load profile");
    User user = await _userRepository.getUser(event.userId).first;
    emit(ProfileLoaded(user: user));
  }

  void _onEditProfile(
    EditProfile event,
    Emitter<ProfileState> emit,
  ) {
    if (state is ProfileLoaded) {
      emit(
        ProfileLoaded(
          user: (state as ProfileLoaded).user,
          // isEditingOn: event.isEditingOn,
        ),
      );
    }
  }

  void _onSaveProfile(
    SaveProfile event,
    Emitter<ProfileState> emit,
  ) {
    logger.i("Profile bloc save profile");
    if (state is ProfileLoaded) {
      _userRepository.updateUser((state as ProfileLoaded).user);
      emit(ProfileLoaded(user: event.user));
    }
  }

  void _onUpdateUserProfilePicture(
    UpdateUserProfilePicture event,
    Emitter<ProfileState> emit,
  ) async {
    if (state is ProfileLoaded) {
      User user = (state as ProfileLoaded).user;
      emit(ProfileLoading());
      String? profilePictureUrl =
          await _storageRepository.uploadImage(user, event.image);
      emit(ProfileLoaded(
          user: user.copyWith(profilePicture: profilePictureUrl)));
    }
  }

  void _onUpdateUserProfile(
    UpdateUserProfile event,
    Emitter<ProfileState> emit,
  ) async {
    logger.i("Profile bloc update profile");
    if (state is ProfileLoaded) {
      emit(ProfileLoading());
      await _userRepository.updateUser(event.user);
      emit(ProfileLoaded(user: event.user));
    }
  }

  @override
  Future<void> close() async {
    _authSubscription?.cancel();
    super.close();
  }
}
