import 'package:class_project/models/priority.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PriorityServices {
  String kPriorityCollection = "priorityCollection";

  ///Create Priority
  Future createPriority(PriorityModel model) async {
    DocumentReference docRef = FirebaseFirestore.instance
        .collection(kPriorityCollection)
        .doc();
    return await FirebaseFirestore.instance
        .collection(kPriorityCollection)
        .doc(docRef.id)
        .set(model.toJson(docRef.id));
  }

  ///Update Priority
  Future updatePriority(PriorityModel model) async {
    return await FirebaseFirestore.instance
        .collection(kPriorityCollection)
        .doc(model.docId)
        .update({'name': model.name});
  }

  ///Delete Priority
  Future deletePriority(PriorityModel model) async {
    return await FirebaseFirestore.instance
        .collection(kPriorityCollection)
        .doc(model.docId)
        .delete();
  }

  ///Get All Priorities
  Stream<List<PriorityModel>> getAllPriorities() {
    return FirebaseFirestore.instance
        .collection(kPriorityCollection)
        .snapshots()
        .map(
          (priorityList) => priorityList.docs
              .map(
                (priorityJson) => PriorityModel.fromJson(priorityJson.data()),
              )
              .toList(),
        );
  }
}
