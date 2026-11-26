import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:education_app/core/services/injection_container_main.dart';
import 'package:education_app/src/auth/data/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DashboardUtils {
  /* We wants this class not instantiable so we create this type constructor
    for this there is no chance to created default constructor. */
  DashboardUtils._();

  // static Stream<LocalUserModel> get userDataStream => FirebaseFirestore.instance...
  // Or:
  static Stream<LocalUserModel> get userDataStream => serviceLocator<FirebaseFirestore>()
      .collection('users')
      .doc( serviceLocator<FirebaseAuth>().currentUser!.uid )
      .snapshots()
      .map( (event) => LocalUserModel.fromMap(event.data()!));
}