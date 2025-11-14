import 'package:arcana/model/NoteHelper.dart';
import 'package:flutter/material.dart';

class notes extends StatefulWidget {
  const notes({Key? key}) : super(key: key);

  @override
  State<notes> createState() => notesState();
}

class notesState extends State<notes> {
  List<Map<String, dynamic>> _note = [];

  void _refreshNote() async {
    final data = await NoteHelper.getNotes();
    setState(() {
      _note = data;
    });
  }

  @override
  void initState() {
    super.initState();
    _refreshNote();
  }

  final TextEditingController titleCont = TextEditingController();
  final TextEditingController bodyCont = TextEditingController();

  void _showForm(int? id) async {
    if (id != null) {
      final existingNote = _note.firstWhere((element) => element['id'] == id);
      titleCont.text = existingNote['title'];
      bodyCont.text = existingNote['body'];
    }

    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: 320,
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(
                    Icons.close,
                    size: 25,
                    color: Colors.brown,
                  ),
                ),
              ),
              const SizedBox(
                height: 25,
              ),
              TextField(
                controller: titleCont,
                decoration: InputDecoration(
                  hintText: 'Term',
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    onPressed: () {
                      titleCont.clear();
                    },
                    icon: const Icon(Icons.clear),
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              TextField(
                controller: bodyCont,
                decoration: InputDecoration(
                  hintText: 'Definition',
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    onPressed: () {
                      bodyCont.clear();
                    },
                    icon: const Icon(Icons.clear),
                  ),
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              MaterialButton(
                onPressed: () async {
                  if (id == null) {
                    await _addNote();
                  }
                  if (id != null) {
                    await _updateNote(id);
                  }
                  Navigator.pop(context);
                  titleCont.clear();
                  bodyCont.clear();
                },
                color: Colors.white,
                elevation: 1,
                child: const Text(
                  'Save',
                  style: TextStyle(
                    color: Colors.brown,
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  Future<void> _addNote() async {
    await NoteHelper.createNote(titleCont.text, bodyCont.text);
    _refreshNote();
  }

  Future<void> _updateNote(int id) async {
    await NoteHelper.updateNote(id, titleCont.text, bodyCont.text);
    _refreshNote();
  }

  void _deleteNote(int id) async {
    await NoteHelper.deleteNote(id);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
      content: Text('Succesfully deleted a Note!'),
    ));
    _refreshNote();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, mainAxisExtent: 250),
        itemCount: _note.length,
        itemBuilder: (context, index) => GestureDetector(
          onLongPress: () => showModalBottomSheet(
              context: context,
              builder: (BuildContext context) {
                return Container(
                  height: 120,
                  child: Column(
                    children: [
                      const Center(
                        child: Text(
                          "Are you sure you want to delete this Note?",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 95, top: 20),
                        child: Row(
                          children: [
                            TextButton(
                              onPressed: () {
                                _deleteNote(_note[index]['id']);
                                Navigator.pop(context);
                              },
                              child: const Text(
                                'Yes',
                                style: TextStyle(
                                  fontSize: 24,
                                  color: Color(0xFF8C6C5F),
                                ),
                              ),
                            ),
                            const SizedBox(width: 85),
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text(
                                'No',
                                style: TextStyle(
                                  fontSize: 24,
                                  color: Color(0xFF8C6C5F),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                );
              }),
          child: Container(
            margin: const EdgeInsets.all(3),
            decoration: const BoxDecoration(
                color: Color(0xFF533C2B),
                borderRadius: BorderRadius.all(Radius.circular(20))),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: FloatingActionButton.small(
                    elevation: 0,
                    backgroundColor: Colors.transparent,
                    onPressed: () => _showForm(_note[index]['id']),
                    tooltip: 'Edit Note',
                    child: const Icon(Icons.edit),
                  ),
                ),
                Text(
                  _note[index]['title'],
                  style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFFF4EEE3)),
                ),
                const SizedBox(height: 30),
                Text(
                  _note[index]['body'],
                  style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w300,
                      color: Color(0xFFfcf3e9)),
                ),
              ],
            ),
          ),
        ),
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
