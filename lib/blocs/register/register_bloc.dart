import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lynx/log.dart';

import '/models/models.dart';
import '/repositories/repositories.dart';

part 'register_event.dart';
part 'register_state.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final UserRepository _userRepository;
  final StorageRepository _storageRepository;

  RegisterBloc({
    required UserRepository userRepository,
    required StorageRepository storageRepository,
  })  : _userRepository = userRepository,
        _storageRepository = storageRepository,
        super(RegisterLoading()) {
    on<StartRegisteration>(_onStartRegisteration);
    on<ContinueRegistration>(_onContinueRegistration);
    on<UpdateUser>(_onUpdateUser);
    on<CreateUser>(_onCreateUser);
    on<UpdateUserImages>(_onUpdateUserImages);
  }

  void _onStartRegisteration(
    StartRegisteration event,
    Emitter<RegisterState> emit,
  ) {
    emit(RegisterLoaded(user: event.user));
  }

  // Only updates the user locally
  void _onContinueRegistration(
    ContinueRegistration event,
    Emitter<RegisterState> emit,
  ) async {
    emit(RegisterLoaded(user: event.user));
  }

  // Updates the user on the database
  void _onUpdateUser(
    UpdateUser event,
    Emitter<RegisterState> emit,
  ) async {
    if (state is RegisterLoaded) {
      _userRepository.updateUser(event.user);
      emit(RegisterLoaded(user: event.user));
    }
  }

  // Creates the user on the database
  void _onCreateUser(
    CreateUser event,
    Emitter<RegisterState> emit,
  ) async {
    if (state is RegisterLoaded) {
      User user = (state as RegisterLoaded).user;
      if (user.id == null) {
        logger.e("User id is null.");
        return;
      }
      emit(RegisterLoading());
      logger.i("Creating new user.");
      await _userRepository.createUser(user);
      logger.i("New user created.");
      emit(RegisterComplete(user: user));
    }
  }

  void _onUpdateUserImages(
    UpdateUserImages event,
    Emitter<RegisterState> emit,
  ) async {
    if (state is RegisterLoaded) {
      User user = (state as RegisterLoaded).user;
      emit(RegisterLoading());
      String? profilePictureUrl =
          await _storageRepository.uploadImage(user, event.image);
      logger.i("Profile picture uploaded.: $profilePictureUrl");
      emit(RegisterLoaded(
          user: user.copyWith(profilePicture: profilePictureUrl)));
    }
  }
}
