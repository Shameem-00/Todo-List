import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_list1/todo_list.dart';
import 'package:todo_list1/todo_model.dart';
import 'package:todo_list1/todo_provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey,
        centerTitle: true,
        title: Text('Home', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
      body: Consumer<TodoProvider>(
        builder: (context, value, child) {
          return ListView.builder(
            itemCount: value.task.length,
            itemBuilder: (BuildContext context, int index) {
              return ListTile(
                title: Text(value.task[index].title),
                subtitle: Text(value.task[index].subtitle),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    value.deleteTask(index);
                  },
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final data = await Navigator.push(context, MaterialPageRoute(builder: (_) => TodoForm()));
          if (data == null) return;
          final todoModel = data as TodoModel;
          context.read<TodoProvider>().addTask(title: todoModel.title, subtitle: todoModel.subtitle);
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
