import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'profile_screen.dart';
import '../widgets/task_tile.dart';

class HomeScreen extends StatefulWidget {
  final bool isDark;
  final Function(bool) onThemeToggle;

  const HomeScreen({
    super.key,
    required this.isDark,
    required this.onThemeToggle,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  List<String> tasks = [];
  TextEditingController taskController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  Future<void> loadTasks() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      tasks = prefs.getStringList('tasks') ?? [];
    });
  }

  Future<void> saveTasks() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('tasks', tasks);
  }

  void addTask() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text('Add New Task', style: TextStyle(fontWeight: FontWeight.bold)),
          content: TextField(
            controller: taskController,
            decoration: const InputDecoration(
              hintText: 'Enter your task',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (taskController.text.trim().isNotEmpty) {
                  setState(() {
                    tasks.add(taskController.text.trim());
                  });
                  saveTasks();
                  taskController.clear();
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Task Added ')),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Task cannot be empty ')),
                  );
                }
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  void editTask(int index) {
    taskController.text = tasks[index];
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text('Edit Task', style: TextStyle(fontWeight: FontWeight.bold)),
          content: TextField(
            controller: taskController,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'Edit your task',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (taskController.text.trim().isNotEmpty) {
                  setState(() {
                    tasks[index] = taskController.text.trim();
                  });
                  saveTasks();
                  taskController.clear();
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Task Updated ✏️')),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Task cannot be empty')),
                  );
                }
              },
              child: const Text('Update'),
            ),
          ],
        );
      },
    );
  }

  void deleteTask(int index) async {
    setState(() {
      tasks.removeAt(index);
    });
    await saveTasks();
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Task Deleted ️')));
  }

  Widget taskList() {
    if (tasks.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/empty.png', height: 180),
            const SizedBox(height: 20),
            const Text(
              'No tasks yet!',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 10),
            const Text(
              'Tap + to add your first task.',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    } else {
      return ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return TaskTile(
            title: tasks[index],
            onEdit: () => editTask(index),
            onDelete: () => deleteTask(index),
          );
        },
      );
    }
  }

  Widget screenContent() {
    if (selectedIndex == 0) {
      return taskList();
    } else {
      return ProfileScreen(
        isDark: widget.isDark,
        onThemeToggle: widget.onThemeToggle,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget? fab;
    if (selectedIndex == 0) {
      fab = FloatingActionButton(
        onPressed: addTask,
        backgroundColor: Colors.indigo,
        child: const Icon(Icons.add, color: Colors.white),
      );
    } else {
      fab = null;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
        centerTitle: true,
        elevation: 4,
      ),
      body: Container(
        padding: const EdgeInsets.all(10),
        child: screenContent(),
      ),
      floatingActionButton: fab,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (v) {
          setState(() {
            selectedIndex = v;
          });
        },
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list_alt), label: "Tasks"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

