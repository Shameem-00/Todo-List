import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:todo_list1/todo_model.dart';

class TodoForm extends StatelessWidget {
  TodoForm({super.key});

  final TextEditingController titleController = TextEditingController();
  final TextEditingController subtitleController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.grey,
        title: Text('To Do List', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                hintText: "Enter Title",
                border: OutlineInputBorder(),
                errorBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.red)),
              ),
            ),
            Gap(10),
            TextField(
              controller: subtitleController,
              decoration: InputDecoration(
                hintText: "Enter Subtitle",
                border: OutlineInputBorder(),
                errorBorder: OutlineInputBorder(borderSide: BorderSide(color: Colors.red)),
              ),
            ),
            Spacer(),
            SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () {
              final data = TodoModel(title: titleController.text, subtitle: subtitleController.text);
              Navigator.pop(context, data);

            }, child: Text('Save'))),

          ],
        ),
      ),
      // bottomNavigationBar:
      // SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () {}, child: Text('Save'))),

    );
  }
}
