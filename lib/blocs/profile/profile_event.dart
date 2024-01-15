part of 'profile_bloc.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

class LoadProfile extends ProfileEvent {
  final String userId;

  const LoadProfile({required this.userId});

  @override
  List<Object?> get props => [userId];
}

class EditProfile extends ProfileEvent {
  final bool isEditingOn;

  const EditProfile({required this.isEditingOn});

  @override
  List<Object?> get props => [isEditingOn];
}

class SaveProfile extends ProfileEvent {
  final User user;

  const SaveProfile({required this.user});

  @override
  List<Object?> get props => [user];
}

class UpdateUserProfile extends ProfileEvent {
  final User user;

  const UpdateUserProfile({required this.user});

  @override
  List<Object?> get props => [user];
}

// class UpdateUserLocation extends ProfileEvent {
//   final Location? location;
//   final GoogleMapController? mapController;
//   final bool isUpdateComplete;

//   const UpdateUserLocation({
//     this.location,
//     this.mapController,
//     this.isUpdateComplete = false,
//   });

//   @override
//   List<Object?> get props => [location, mapController, isUpdateComplete];
// }

class UpdateUserProfilePicture extends ProfileEvent {
  final User? user;
  final XFile image;

  const UpdateUserProfilePicture({
    this.user,
    required this.image,
  });

  @override
  List<Object?> get props => [user, image];
}
