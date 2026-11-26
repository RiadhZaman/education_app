import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:education_app/core/common/features/course/domain/entities/course.dart';
import 'package:education_app/core/utils/data_type_def.dart';

class CourseModel extends Course {
  const CourseModel({
    required super.id,
    required super.title,
    required super.numberOfExams,
    required super.numberOfMaterials,
    required super.numberOfVideos,
    required super.groupId,
    required super.createdAt,
    required super.updatedAt,
    super.description,
    super.image,
    super.imageIsFile = false
  });

  CourseModel.empty() : this (
    id: '_empty.id',
    title: '_empty.title',
    description: '_empty.description',
    numberOfExams: 0,
    numberOfMaterials: 0,
    numberOfVideos: 0,
    groupId: '_empty.groupId',
    image: '_empty.image',
    createdAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );

  CourseModel.fromMap(DataMapRz course) : super(
    id: course['id'] as String,
    title: course['title'] as String,
    description: course['description'] as String?,
    groupId: course['groupId'] as String,
    numberOfExams: ( course['numberOfExams'] as num ).toInt(),
    numberOfMaterials: ( course['numberOfMaterials'] as num ).toInt(),
    numberOfVideos: ( course['numberOfVideos'] as num ).toInt(),
    image: course['image'] as String?,
    createdAt: ( course['createdAt'] as Timestamp ).toDate(),
    updatedAt: ( course['updatedAt'] as Timestamp ).toDate(),
  );

  CourseModel copyWith({
    String? id,
    String? title,
    String? description,
    int? numberOfExams,
    int? numberOfMaterials,
    int? numberOfVideos,
    String? groupId,
    String? image,
    bool? imageIsFile,
    DateTime? createdAt,
    DateTime? updatedAt,
}) {
    return CourseModel(
        id: id ?? this.id,
        title: title ?? this.title,
        description: description ?? this.description,
        groupId: groupId ?? this.groupId,
        image: image ?? this.image,
        numberOfExams: numberOfExams ?? this.numberOfExams,
        numberOfMaterials: numberOfMaterials ?? this.numberOfMaterials,
        numberOfVideos: numberOfVideos ?? this.numberOfVideos,
        imageIsFile: imageIsFile ?? this.imageIsFile,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        );
  }

  DataMapRz toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'groupId': groupId,
      'image': image,
      'numberOfExams': numberOfExams,
      'numberOfMaterials': numberOfMaterials,
      'numberOfVideos': numberOfVideos,
      'createdAt': FieldValue.serverTimestamp(),  /* Here we use server time stamp
          from firebase because it save as global timestamp so it will handel
          international time difference if we used DateTime.now() then it will set the
          local time stamp, then for international uses it will create problem
          from time difference. */
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }
}