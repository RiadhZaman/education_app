import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:education_app/core/enums/update_user_action.dart';
import 'package:education_app/core/errors/exceptions_rz.dart';
import 'package:education_app/core/utils/consts.dart';
import 'package:education_app/core/utils/data_type_def.dart';
import 'package:education_app/src/auth/data/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';

abstract class AuthRemoteDataSource {

  const AuthRemoteDataSource();

  Future<void> forgotPassword(String email);

  Future<LocalUserModel> signIn({
    required String email,
    required String password,});

  Future<void> signUp({
    required String email,
    required String fullName,
    required String password,});

  Future<void> updateUser({
    required UpdateUserAction action,
    dynamic userData, });
}

class AuthRemoteDataSourceImplementation implements AuthRemoteDataSource {

  AuthRemoteDataSourceImplementation({
    required FirebaseAuth authClient,
    required FirebaseFirestore cloudStoreClient,
    required FirebaseStorage dbClient})
      : _authClient = authClient,
        _cloudStoreClient = cloudStoreClient,
        _dbClient = dbClient;

  final FirebaseAuth _authClient;
  final FirebaseFirestore _cloudStoreClient;
  final FirebaseStorage _dbClient;

  @override
  Future<void> forgotPassword(String email) async {
    try {
      await _authClient.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (error) {
      throw ServerExceptionRz(
        message: error.message ?? 'Error Occurred!', //"FirebaseAuthException" message is nullable so we need to add our own message because our Exception message in not nullable.
        statusCode: error.code, //"FirebaseAuthException" code is string type.
      );
    } catch (error, stack) {  // 'catch' have another parameter which is stack.
      debugPrintStack(stackTrace: stack);
      throw ServerExceptionRz(message: error.toString(), statusCode: '505');
    }

  }

  @override
  Future<LocalUserModel> signIn({required String email, required String password}) async {
    try {
      final result = await _authClient.signInWithEmailAndPassword(email: email, password: password);
      final user  = result.user;

      if( user == null ) {
        throw const ServerExceptionRz(message: 'Please Try again later.', statusCode: 'Unknown Error');
      }

      var userData = await _getUserData(user.uid);  //Here 'await' key word is very importent.

      if(userData.exists) {
        return LocalUserModel.fromMap(userData.data()!);
      }

      //If not exist then create/update the user:
      await _setUserData(user,email);
      userData = await _getUserData(user.uid);
      return LocalUserModel.fromMap(userData.data()!);

    } on FirebaseAuthException catch (error) {
      throw ServerExceptionRz(
        message: error.message ?? 'Error Occurred!', //"FirebaseAuthException" message is nullable so we need to add our own message because our Exception message in not nullable.
        statusCode: error.code, //"FirebaseAuthException" code is string type.
      );
    } on ServerExceptionRz {
      rethrow;    // We 'rethrow' because we already thrown an error on ' if( user == null ) ' block inside of this method.
    } catch (error, stack) {  // 'catch' have another parameter which is stack.
      debugPrintStack(stackTrace: stack);
      throw ServerExceptionRz(message: error.toString(), statusCode: '505');
    }
  }

  @override
  Future<void> signUp({required String email, required String fullName, required String password}) async {
    try {
      final userCredential = await _authClient.createUserWithEmailAndPassword(email: email, password: password);

      await userCredential.user?.updateDisplayName(fullName);
      await userCredential.user?.updatePhotoURL(kDefaultAvatar);
      await _setUserData(_authClient.currentUser!, email);  //Saving User data on Firestore Database.

    } on FirebaseAuthException catch (error) {
      throw ServerExceptionRz(
          message: error.message ?? 'Error Detected.',
          statusCode: error.code,
      );
    } catch(error, stack) {
      debugPrintStack(stackTrace: stack);
      throw ServerExceptionRz(message: error.toString(), statusCode: '505');
    }
  }

  @override
  Future<void> updateUser({required UpdateUserAction action, dynamic userData}) async {
    try {
      switch (action) {
        case UpdateUserAction.email :
          await _authClient.currentUser?.verifyBeforeUpdateEmail(userData as String);
          await _updateUserData({'email' : userData});
          break;

        case UpdateUserAction.displayName :
          await _authClient.currentUser?.updateDisplayName(userData as String);
          await _updateUserData({'fullName' : userData});
          break;

        case UpdateUserAction.profilePic :
          final databaseRef = _dbClient.ref().child('profile_pic/${_authClient.currentUser?.uid}');
          await databaseRef.putFile(userData as File);

          final imageUrl = await databaseRef.getDownloadURL();
          await _authClient.currentUser?.updatePhotoURL(imageUrl);
          await _updateUserData({'profilePic': imageUrl});
          break;

        case UpdateUserAction.password :
        //Check if email not exist:
          if(_authClient.currentUser?.email == null) {
            throw const ServerExceptionRz(message: 'User not Exist.', statusCode: 'Insufficient Permissions.');
          }
          //Else we varified the user is authenticate using the FirebaseAuth's method.
          final newData = jsonDecode(userData as String) as DataMapRz; //Or Map<String, dynamic>
          await _authClient.currentUser?.reauthenticateWithCredential(
            EmailAuthProvider.credential(
                email: _authClient.currentUser!.email!,
                password: newData['oldPassword'] as String),
          );

          await _authClient.currentUser?.updatePassword(newData['newPassword'] as String);
          break;

        case UpdateUserAction.bio :
          await _updateUserData({'bio' : userData as String});
          break;
      }
    } on FirebaseAuthException catch(error) {
      throw ServerExceptionRz(
          message: error.message ?? 'Error Detected.',
          statusCode: error.code,
      );
    } catch(error, stack) {
      debugPrintStack(stackTrace: stack);
      throw ServerExceptionRz(message: error.toString(), statusCode: '505');
    }
  }

  Future<DocumentSnapshot<DataMapRz>> _getUserData(String uid) async {
    return _cloudStoreClient.collection('users').doc(uid).get();
  }

  Future<void> _setUserData(User user, String fallbackEmail) async {  // Here 'User' is 'FirebaseAuth' package's object.
    await _cloudStoreClient.collection('users').doc(user.uid).set(
      LocalUserModel(
          uid: user.uid,
          email: user.email ?? fallbackEmail,
          fullName: user.displayName ?? '',
          profilePic: user.photoURL ?? '',
          points: 1
      ).toMap(),
    );
  }

  Future<void> _updateUserData(DataMapRz usrData) async {
    await _cloudStoreClient.collection('users').doc(_authClient.currentUser!.uid).update(usrData);
  }

}