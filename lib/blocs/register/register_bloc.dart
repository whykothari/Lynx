import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';

import '/models/models.dart';
import '/repositories/repositories.dart';

part 'register_event.dart';
part 'register_state.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final DatabaseRepository _databaseRepository;
  final StorageRepository _storageRepository;

  RegisterBloc({
    required DatabaseRepository databaseRepository,
    required StorageRepository storageRepository,
  })  : _databaseRepository = databaseRepository,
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
  ) async {
    //_databaseRepository.createUser(event.user);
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
      _databaseRepository.updateUser(event.user);
      emit(RegisterLoaded(user: event.user));
    }
  }

  // Creates the user on the database
  void _onCreateUser(
    CreateUser event,
    Emitter<RegisterState> emit,
  ) async {
    _databaseRepository.createUser(event.user);
    emit(RegisterLoaded(user: event.user));
  }

  void _onUpdateUserImages(
    UpdateUserImages event,
    Emitter<RegisterState> emit,
  ) async {
    if (state is RegisterLoaded) {
      User user = (state as RegisterLoaded).user;
      await _storageRepository.uploadImage(user, event.image);
      _databaseRepository.getUser(user.id!).listen((user) {
        add(UpdateUser(user: user));
      });
    }
  }
}
