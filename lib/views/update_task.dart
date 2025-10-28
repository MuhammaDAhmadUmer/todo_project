import 'package:class_project/models/task.dart';
import 'package:class_project/services/task.dart';
import 'package:class_project/views/get_all_task.dart';
import 'package:flutter/material.dart';

class UpdateTaskView extends StatefulWidget {
  final TaskModel model;

  const UpdateTaskView({super.key, required this.model});

  @override
  State<UpdateTaskView> createState() => _UpdateTaskViewState();
}

class _UpdateTaskViewState extends State<UpdateTaskView> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  bool isLoading = false;

  @override
  void initState() {
    titleController = TextEditingController(text: widget.model.title);
    descriptionController = TextEditingController(
      text: widget.model.description,
    );
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Update Task")),
      body: Column(
        children: [
          TextField(controller: titleController),
          TextField(controller: descriptionController),

          SizedBox(height: 30),
          isLoading
              ? Center(child: CircularProgressIndicator())
              : ElevatedButton(
                  onPressed: () async {
                    if (titleController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Title cannot be empty.")),
                      );
                      return;
                    }
                    if (descriptionController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Description cannot be empty.")),
                      );
                      return;
                    }

                    try {
                      isLoading = true;
                      setState(() {});

                      await TaskServices()
                          .updateTask(
                            TaskModel(
                              docId: widget.model.docId,
                              title: titleController.text,
                              description: descriptionController.text,
                            ),
                          )
                          .then((val) {
                            showDialog(

                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  backgroundColor: Colors.deepPurple[100],
                                  title: Text("Message"),
                                  content: Text(
                                    "Task has been updated successfully",
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                GetAllTaskView(),
                                          ),
                                        );
                                      },
                                      child: Text("Okay"),
                                    ),
                                    // TextButton(onPressed: () {}, child: Text("No")),
                                  ],
                                );
                              },
                            );
                          });
                    } catch (e) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(e.toString())));
                    }
                  },
                  child: Text("Update Task"),
                ),
        ],
      ),
    );
  }
}
