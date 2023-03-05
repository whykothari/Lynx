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
  final bool isEditing;

  const EditProfile({required this.isEditing});

  @override
  List<Object?> get props => [isEditing];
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

// class UpdateUserImages extends OnboardingEvent {
//   final User? user;
//   final XFile image;

//   const UpdateUserImages({
//     this.user,
//     required this.image,
//   });

//   @override
//   List<Object?> get props => [user, image];
// } 
