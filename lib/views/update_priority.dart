import 'package:class_project/models/priority.dart';
import 'package:class_project/models/task.dart';
import 'package:class_project/services/priority.dart';
import 'package:class_project/services/task.dart';
import 'package:class_project/views/get_all_task.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

class UpdatePriorityView extends StatefulWidget {
  final PriorityModel model;

  const UpdatePriorityView({super.key, required this.model});

  @override
  State<UpdatePriorityView> createState() => _UpdatePriorityViewState();
}

class _UpdatePriorityViewState extends State<UpdatePriorityView> {
  TextEditingController titleController = TextEditingController();
  bool isLoading = false;

  @override
  void initState() {
    titleController = TextEditingController(text: widget.model.name.toString());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Update Priority")),
      body: Column(
        children: [
          TextField(controller: titleController),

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

                    try {
                      isLoading = true;
                      setState(() {});

                      await PriorityServices()
                          .updatePriority(
                            PriorityModel(
                              name: titleController.text,

                              docId: widget.model.docId.toString(),
                            ),
                          )
                          .then((val) {
                            isLoading = false;
                            setState(() {});
                            showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  title: Text("Message"),
                                  content: Text(
                                    "Priority has been updated successfully",
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                        Navigator.pop(context);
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
                  child: Text("Update Priority"),
                ),
        ],
      ),
    );
  }
}
