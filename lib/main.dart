
import 'package:flutter/material.dart';

void main() {
  runApp(StudentStudyPlannerApp());
}

class StudentStudyPlannerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Study Planner',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: TaskPage(),
    );
  }
}

class Task {
  String title;
  bool completed;

  Task({
    required this.title,
    this.completed = false,
  });
}

class TaskPage extends StatefulWidget {
  @override
  _TaskPageState createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  TextEditingController taskController = TextEditingController();

  List<Task> tasks = [
    Task(title: 'Study for exam'),
    Task(title: 'Finish homework'),
    Task(title: 'Record project video'),
  ];

  void addTask() {
    if (taskController.text.isNotEmpty) {
      setState(() {
        tasks.add(Task(title: taskController.text));
        taskController.clear();
      });
    }
  }

  void toggleTask(int index) {
    setState(() {
      tasks[index].completed = !tasks[index].completed;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo.shade50,
      appBar: AppBar(
        title: Text('Student Study Planner'),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              'My Study Tasks',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),

            SizedBox(height: 20),

            TextField(
              controller: taskController,
              decoration: InputDecoration(
                labelText: 'Enter a new task',
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
            ),

            SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: addTask,
                child: Text('Add Task'),
              ),
            ),

            SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      leading: Checkbox(
                        value: tasks[index].completed,
                        onChanged: (value) {
                          toggleTask(index);
                        },
                      ),
                      title: Text(
                        tasks[index].title,
                        style: TextStyle(
                          decoration: tasks[index].completed
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),
                      subtitle: Text(
                        tasks[index].completed
                            ? 'Completed'
                            : 'Not Completed',
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}