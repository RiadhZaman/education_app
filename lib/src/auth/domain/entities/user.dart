import 'package:equatable/equatable.dart';

class LocalUser extends Equatable {

  const LocalUser({
    required this.uid,
    required this.email,
    required this.fullName,
    required this.points,
    this.groupIds = const [],
    this.enrolledCourseIds = const [],
    this.following = const [],
    this.followers = const [],
    this.profilePic,
    this.bio,
  });

  //For testing purpose:
  const LocalUser.empty() : this (
      uid : '',
      email : '',
      fullName : '',
      profilePic : '',
      bio : '',
      points : 0,
      groupIds : const [],
      enrolledCourseIds : const [],
      following : const [],
      followers : const [],
  );

  final String uid;
  final String email;
  final String fullName;
  final String? profilePic;
  final String? bio;
  final int points;
  final List<String>? groupIds;
  final List<String>? enrolledCourseIds;
  final List<String>? following;
  final List<String>? followers;

  @override
  List<Object?> get props => [uid, email, fullName, profilePic, bio, points,
    groupIds?.length, enrolledCourseIds?.length, following?.length, followers?.length];

  //For testing purpose:
  @override
  String toString() {
    return 'LocalUser{uid: $uid, email: $email, fullName: $fullName, bio: $bio, points: $points}';
  }

  // @override
  // bool get stringify => true;
}