import 'package:flutter/material.dart';

void main() {
  runApp(TodoApp());
}

class TodoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To-Do List APP',
      theme: ThemeData(      
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      debugShowCheckedModeBanner: false,
      home: TodoHome(),
    );
  }
}

class TodoHome extends StatefulWidget {
  @override
  _TodoHomeState createState() => _TodoHomeState();
}

class _TodoHomeState extends State<TodoHome> {
  final List<String> _tasks = [];
  final TextEditingController _controller =TextEditingController();


  void _addTask() {
    if (_controller.text.trim().isEmpty) return;
    setState((){
      _tasks.add(_controller.text.trim());
      _controller.clear();
    });
  }

  void _delTask(int index){
    setState((){
      _tasks.removeAt(index);
    });
  }

  void _toggleComplete(int index){
    setState((){
      if(_tasks[index].startsWith("D ")){
        _tasks[index] = _tasks[index].substring(2);
      }
      else{
        _tasks[index] = "D ${_tasks[index]}";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My To-Do List"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'Enter Task',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _addTask,
                  child: const Text('ADD'),
                ),
              ],
            ),
          ),
          Expanded(
            child: _tasks.isEmpty
              ? const Center(
                  child: Text(
                    'No Task Yet! Add One',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  itemCount: _tasks.length,
                  itemBuilder: (context, index){
                    return Card(
                      child: ListTile(
                        title: Text(
                          _tasks[index],
                          style: TextStyle(
                            decoration: _tasks[index].startsWith("D ")
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                          )
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.check, color: Colors.green),
                              onPressed: () => _toggleComplete(index),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _delTask(index),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
          ),
        ],
      ),
    );
  }
}
