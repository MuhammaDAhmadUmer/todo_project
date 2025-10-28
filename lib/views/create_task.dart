import 'package:class_project/models/task.dart';
import 'package:class_project/providers/user.dart';
import 'package:class_project/services/task.dart';
import 'package:class_project/views/get_all_task.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CreateTaskView extends StatefulWidget {
  const CreateTaskView({super.key});

  @override
  State<CreateTaskView> createState() => _CreateTaskViewState();
}

class _CreateTaskViewState extends State<CreateTaskView> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    var userProvider = Provider.of<UserProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text("Create Task")),
      body: Column(
        children: [
          TextField(controller: titleController),
          TextField(controller: descriptionController),

          SizedBox(height: 30),
          ElevatedButton(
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
                    .createTask(
                      TaskModel(
                        title: titleController.text,
                        description: descriptionController.text,
                        isCompleted: false,
                        userID: userProvider.getUser().docId.toString(),
                        createdAt: DateTime.now().microsecondsSinceEpoch,
                      ),
                    )
                    .then((val) {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: Text("Message"),
                            content: Text("Task has been created successfully"),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => GetAllTaskView(),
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
            child: Text("Create Task"),
          ),
        ],
      ),
    );
  }
}
