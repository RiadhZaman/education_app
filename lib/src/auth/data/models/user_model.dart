import 'package:education_app/core/utils/data_type_def.dart';
import 'package:education_app/src/auth/domain/entities/user.dart';

class LocalUserModel extends LocalUser {
  const LocalUserModel({
    required super.uid,
    required super.email,
    required super.fullName,
    required super.points,
    super.groupIds,
    super.enrolledCourseIds,
    super.following,
    super.followers,
    super.profilePic,
    super.bio
  });

  //For testing:
  const LocalUserModel.empty() : this(
    uid: '',
    email: '',
    fullName: '',
    points: 0,
  );

  LocalUserModel.fromMap(/*DataMapRz  Or, */Map<String, dynamic> map) : super(
    uid: map['uid'] as String,
    email: map['email'] as String,
    fullName: map['fullName'] as String,
    points: (map['points'] as num).toInt(),  /* First we converted it into 'num'
                           because if we getting JSON from server then directly
                           not work 'toInt()' for converting integer. */
    profilePic: map['profilePic'] as String?,
    bio: map['bio'] as String?,
    // groupIds: List<String>.from(map['groupIds'] as List<dynamic>),
    //Or:
    groupIds: (map['groupIds'] as List<dynamic>).cast<String>(), /*If we getting
          JSON from server then we can't convert into directly 'String'. So we
          need to conver list element into 'dynamic' and then we cast/convert those element into 'String'*/
    enrolledCourseIds: (map['enrolledCourseIds'] as List<dynamic>).cast<String>(),
    following: (map['following'] as List<dynamic>).cast<String>(),
    followers: (map['followers'] as List<dynamic>).cast<String>(),
  );

  DataMapRz toMap() => {
    'uid' : uid,
    'email' : email,
   'fullName' : fullName,
    'points' : points,
    'profilePic' : profilePic,
    'bio' : bio,
    'groupIds' : groupIds,
    'enrolledCourseIds' : enrolledCourseIds,
    'following' : following,
    'followers' : followers,
  };

  LocalUserModel copyWith({
    String? uid,
    String? email,
    String? fullName,
    String? profilePic,
    String? bio,
    int? points,
    List<String>? groupIds,
    List<String>? enrolledCourseIds,
    List<String>? following,
    List<String>? followers,}) {

    return LocalUserModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      points: points ?? this.points,
      profilePic: profilePic ?? this.profilePic,
      bio: bio ?? this.bio,
      groupIds: groupIds ?? this.groupIds,
      enrolledCourseIds: enrolledCourseIds ?? this.enrolledCourseIds,
      followers: followers ?? this.followers,
      following: following ?? this.following,
    );
  }
}