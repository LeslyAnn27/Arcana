import 'package:flutter/material.dart';
import 'package:arcana/model/TaskHelper.dart';

class task extends StatefulWidget {
  const task({Key? key}) : super(key: key);

  @override
  taskState createState() => taskState();
}

class taskState extends State<task> {
  List<Map<String, dynamic>> _task = [];

  void _refreshTask() async {
    final data = await TaskHelper.getTasks();
    setState(() {
      _task = data;
    });
  }

  @override
  void initState() {
    super.initState();
    _refreshTask();
  }

  final TextEditingController titleCon = TextEditingController();
  final TextEditingController bodyCon = TextEditingController();

  void _showForm(int? id) async {
    if (id != null) {
      final existingTask = _task.firstWhere((element) => element['id'] == id);
      titleCon.text = existingTask['title'];
      bodyCon.text = existingTask['body'];
    }

    showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Container(
            height: 250,
            child: Padding(
              padding: const EdgeInsets.only(top: 15, left: 10, right: 10),
              child: ListView(
                children: [
                  TextField(
                    controller: titleCon,
                    decoration: InputDecoration(
                      labelText: 'Title',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5)),
                      suffixIcon: IconButton(
                        onPressed: () {
                          titleCon.clear();
                        },
                        icon: const Icon(Icons.clear),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  TextField(
                    controller: bodyCon,
                    decoration: InputDecoration(
                      hintText: 'Definition',
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(5)),
                      suffixIcon: IconButton(
                        onPressed: () {
                          bodyCon.clear();
                        },
                        icon: const Icon(Icons.clear),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  ElevatedButton(
                    style: ButtonStyle(
                      backgroundColor:
                          MaterialStateProperty.all<Color>(Colors.brown),
                    ),
                    onPressed: () async {
                      if (id == null) {
                        await _addTask();
                      }
                      if (id != null) {
                        await _updateTask(id);
                      }

                      titleCon.text = '';
                      bodyCon.text = '';
                      Navigator.pop(context);
                    },
                    child: Text(id == null ? 'Create New' : 'Update '),
                  ),
                ],
              ),
            ),
          );
        });
  }

  Future<void> _addTask() async {
    await TaskHelper.createTask(titleCon.text, bodyCon.text);
    _refreshTask();
  }

  Future<void> _updateTask(int id) async {
    await TaskHelper.updateTask(id, titleCon.text, bodyCon.text);
    _refreshTask();
  }

  void _deleteTask(int id) async {
    await TaskHelper.deleteTask(id);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
      content: Text('Succesfully deleted a Task!'),
    ));
    _refreshTask();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: _task.length,
        itemBuilder: (context, index) {
          return Card(
            color: Colors.brown,
            elevation: 2.0,
            child: ListTile(
              title: Text(_task[index]['title']),
              subtitle: Text(_task[index]['body']),
              trailing: SizedBox(
                width: 100,
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => _showForm(_task[index]['id']),
                      icon: const Icon(Icons.edit),
                    ),
                    IconButton(
                      onPressed: () => _deleteTask(_task[index]['id']),
                      icon: const Icon(Icons.delete),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.brown,
        onPressed: () => _showForm(null),
        tooltip: 'Add Task',
        child: const Icon(Icons.add),
      ),
    );
  }
}
