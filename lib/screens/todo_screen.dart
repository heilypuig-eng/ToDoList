import 'package:flutter/material.dart';

class Todo {
  String title;
  bool isDone;

  Todo({required this.title, this.isDone = false});
}

class TodoScreen extends StatefulWidget {
  @override
  _TodoScreenState createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  List<Todo> tasks = [];

  // 🟢 CREATE (con modal)
  void showAddTaskDialog() {
    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Nueva tarea"),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(hintText: "Escribe tu tarea"),
        ),
        actions: [
          TextButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                setState(() {
                  tasks.add(Todo(title: controller.text));
                });
              }
              Navigator.pop(context);
            },
            child: Text("Agregar"),
          )
        ],
      ),
    );
  }

  // 🟡 UPDATE (editar)
  void editTask(int index) {
    TextEditingController controller =
        TextEditingController(text: tasks[index].title);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Editar tarea"),
        content: TextField(controller: controller),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                tasks[index].title = controller.text;
              });
              Navigator.pop(context);
            },
            child: Text("Guardar"),
          )
        ],
      ),
    );
  }

  // 🔴 DELETE
  void deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  // ✔ MARCAR COMPLETADA
  void toggleTask(int index) {
    setState(() {
      tasks[index].isDone = !tasks[index].isDone;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF1F5), // fondo rosado claro
      appBar: AppBar(
        title: Text("Lista de tareas"),
        backgroundColor: Color(0xFFE91E63),
      ),

      // ➕ BOTÓN FLOTANTE
      floatingActionButton: FloatingActionButton(
        onPressed: showAddTaskDialog,
        backgroundColor: Color(0xFFD81B60),
        child: Icon(Icons.add),
      ),

      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final task = tasks[index];

          return Card(
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              leading: Checkbox(
                value: task.isDone,
                activeColor: Color(0xFFE91E63),
                onChanged: (_) => toggleTask(index),
              ),
              title: Text(
                task.title,
                style: TextStyle(
                  decoration:
                      task.isDone ? TextDecoration.lineThrough : null,
                  color: task.isDone ? Colors.grey : Colors.black,
                ),
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(Icons.edit, color: Color(0xFFE91E63)),
                    onPressed: () => editTask(index),
                  ),
                  IconButton(
                    icon: Icon(Icons.delete, color: Colors.grey),
                    onPressed: () => deleteTask(index),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}