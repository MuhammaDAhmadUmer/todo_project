import 'package:class_project/models/priority.dart';
import 'package:class_project/services/priority.dart';
import 'package:flutter/material.dart';

class CreatePriorityView extends StatefulWidget {
  const CreatePriorityView({super.key});

  @override
  State<CreatePriorityView> createState() => _CreatePriorityViewState();
}

class _CreatePriorityViewState extends State<CreatePriorityView> {
  TextEditingController titleController = TextEditingController();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create Priority")),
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
                          .createPriority(
                            PriorityModel(
                              name: titleController.text,

                              createdAt: DateTime.now().microsecondsSinceEpoch,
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
                                    "Priority has been created successfully",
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
                  child: Text("Create Priority"),
                ),
        ],
      ),
    );
  }
}
