import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:education_app/core/common/features/course/data/models/course_model.dart';
import 'package:education_app/core/common/features/course/domain/entities/course.dart';
import 'package:education_app/core/utils/data_type_def.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../../fixtures/fixture_reader.dart';

void main() {

  final timeStampData = {
    '_seconds': 1779634563430,
    '_nanosecond': 123456000,
  };

  final dateDigestedByDart = DateTime.fromMillisecondsSinceEpoch( timeStampData['_seconds']! )
      .add( Duration(microseconds: timeStampData['_nanosecond']!),);

  final timeStamp = Timestamp.fromDate(dateDigestedByDart);

  // final timeStamp = Timestamp(timeStampData['_seconds']!, timeStampData['_nanoseconds']!);

  final tCourseModel = CourseModel.empty();

  final tCourseMap = jsonDecode(fixture('course_dummy.json')) as DataMapRz;
  tCourseMap['createdAt'] = timeStamp;
  tCourseMap['updatedAt'] = timeStamp;


  test('Should be a subclass of [Course] entity.', () {

    expect(tCourseModel, isA<Course>());
  });

  group('empty', () {
    test('Should return [CourseModel] with empty data.', ()  {

      final result = CourseModel.empty();

      expect( result.title, '_empty.title' );
    });
  });
  
  group('fromMap', () {
    test('Should return a [CourseModel] with the correct data.', () async {

      final result = CourseModel.fromMap( tCourseMap );

      expect( result, equals( tCourseModel ) );
    });
  });

  group( 'toMap', () {
    test('Should return [CourseMap] with the proper data.', () async {
      
      final result = tCourseModel.toMap()..remove('createdAt')..remove('updatedAt');

      final tMap = DataMapRz.from(tCourseMap)..remove('createdAt')..remove('updatedAt');
      
      expect( result, equals(tMap) );
    });
  });
    
    group('copyWith', () {
      test('Should return a [CourseModel] with the new data', () async {
        
        final result = tCourseModel.copyWith( title: 'New Title', );
        
        expect( result.title,'New Title' );
      });
    });
}