import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:education_app/core/utils/data_type_def.dart';
import 'package:education_app/src/chat/domain/entities/group.dart';

class GroupModel extends Group{
  const GroupModel({
    required super.id,
    required super.name,
    required super.courseId,
    required super.members,
    super.lastMessage,
    super.groupImageUrl,
    super.lastMessageTimeStamp,
    super.lastMessageSenderName
  });

  GroupModel.empty() : this(
    id: '',
    name: '',
    courseId: '',
    members: [],
    lastMessage: '',
    groupImageUrl: '',
    lastMessageTimeStamp: DateTime.now(),
    lastMessageSenderName: '',
  );

  GroupModel.fromMap( Map<String, dynamic> group) : this(
    id: group['id'] as String,
    name:  group['name'] as String,
    courseId: group['courseId'] as String,
    members: List<String>.from( group['members'] as List<dynamic> ),
    //Or:
    // members: (group['members'] as List<dynamic>).cast<String>(),
    //Or:
    // members: (group['members'] as List<dynamic>).map( (item) => item as String).toList(),
    lastMessage: group['lastMessage'] as String?,
    groupImageUrl: group['groupImageUrl'] as String?,
    lastMessageSenderName: group['lastMessageSenderName'] as String?,
    lastMessageTimeStamp: (group['lastMessageTimeStamp'] as Timestamp?)?.toDate(),
  );

  GroupModel copyWith(
     String? id,
     String? name,
     String? courseId,
     List<String>? members,
     String? lastMessage,
     String? groupImageUrl,
     DateTime? lastMessageTimeStamp,
     String? lastMessageSenderName
      ) {
    return GroupModel(
      id: id ?? this.id,
      name: name ?? this.name,
      courseId: courseId ?? this.courseId,
      members: members ?? this.members,
      lastMessage: lastMessage ?? this.lastMessage,
      groupImageUrl: groupImageUrl ?? this.groupImageUrl,
      lastMessageTimeStamp: lastMessageTimeStamp ?? this.lastMessageTimeStamp,
      lastMessageSenderName: lastMessageSenderName ?? this.lastMessageSenderName,
    );
  }

  DataMapRz toMap() {
    return {
      'id': id,
      'name': name,
      'courseId': courseId,
      'members': members,
      'lastMessage': lastMessage,
      'groupImageUrl': groupImageUrl,
      'lastMessageTimeStamp': lastMessage == null ? null : FieldValue.serverTimestamp(),
      'lastMessageSenderName': lastMessageSenderName,
    };
  }
}