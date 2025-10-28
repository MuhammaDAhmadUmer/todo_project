import 'package:class_project/models/task.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TaskServices {
  ///Create Task
  Future createTask(TaskModel taskModel) async {
    DocumentReference docRef = FirebaseFirestore.instance
        .collection('taskCollection')
        .doc();
    return await FirebaseFirestore.instance
        .collection('taskCollection')
        .doc(docRef.id)
        .set(taskModel.toJson(docRef.id));
  }

  ///Update Task
  Future updateTask(TaskModel taskModel) async {
    return await FirebaseFirestore.instance
        .collection('taskCollection')
        .doc(taskModel.docId)
        .update({
          'title': taskModel.title,
          'description': taskModel.description,
        });
  }

  ///Delete Task
  Future deleteTask(TaskModel taskModel) async {
    return await FirebaseFirestore.instance
        .collection('taskCollection')
        .doc(taskModel.docId)
        .delete();
  }

  ///Mark Task As Complete
  Future markTaskAsComplete(TaskModel taskModel) async {
    return await FirebaseFirestore.instance
        .collection('taskCollection')
        .doc(taskModel.docId)
        .update({'isCompleted': true});
  }

  ///Get All Tasks
  Stream<List<TaskModel>> getAllTask(String userID) {
    return FirebaseFirestore.instance
        .collection('taskCollection')
        .where('userID', isEqualTo: userID)
        .snapshots()
        .map(
          (taskList) => taskList.docs
              .map((taskJson) => TaskModel.fromJson(taskJson.data()))
              .toList(),
        );
  }

  ///Get Completed Tasks
  Stream<List<TaskModel>> getCompletedTask() {
    return FirebaseFirestore.instance
        .collection('taskCollection')
        .where('isCompleted', isEqualTo: true)
        .snapshots()
        .map(
          (taskList) => taskList.docs
              .map((taskJson) => TaskModel.fromJson(taskJson.data()))
              .toList(),
        );
  }

  ///Get InCompleted Tasks
  Stream<List<TaskModel>> getInCompletedTask() {
    return FirebaseFirestore.instance
        .collection('taskCollection')
        .where('isCompleted', isEqualTo: false)
        .snapshots()
        .map(
          (taskList) => taskList.docs
              .map((taskJson) => TaskModel.fromJson(taskJson.data()))
              .toList(),
        );
  }
}
