import 'package:flutter/material.dart';
import 'package:arcana/model/SchedHelper.dart';

class classSched extends StatefulWidget {
  const classSched({Key? key}) : super(key: key);

  @override
  State<classSched> createState() => _classSchedState();
}

class _classSchedState extends State<classSched> {
  List<Map<String, dynamic>> _sched = [];
  List schedule = ['Start', 'End', 'Subject', 'Date'];

  int rowCount = 0;

  void _refreshSched() async {
    final data = await SchedHelper.getScheds();
    setState(() {
      _sched = data;
    });
  }

  @override
  void initState() {
    super.initState();
    _refreshSched();
  }

  final startCon = TextEditingController();
  final endCon = TextEditingController();
  final subjCon = TextEditingController();
  final dateCon = TextEditingController();

  void _showForm(int? id) async {
    if (id != null) {
      final existingSched = _sched.firstWhere((element) => element['id'] == id);
      startCon.text = existingSched['start'];
      endCon.text = existingSched['end'];
      subjCon.text = existingSched['subject'];
      dateCon.text = existingSched['date'];
    }

  

    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          color: const Color(0xFFEEE3CB),
          height: 390,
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
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    SizedBox(
                      width: 150,
                      height: 50,
                      child: TextField(
                        controller: startCon,
                        decoration: InputDecoration(
                            hintText: 'Class Start',
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5))),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      '-',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      height: 50,
                      width: 150,
                      child: TextField(
                        controller: endCon,
                        decoration: InputDecoration(
                            hintText: 'Class End',
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5))),
                      ),
                    ),
                  ],
                ),
              ),
              
             const SizedBox(
                height: 25,
              ),
        
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: subjCon,
                  decoration: InputDecoration(
                    hintText: 'Subject',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5)),
              
                    suffixIcon: IconButton(
                      onPressed: () {
                    
                        subjCon.clear();
                      },
                      icon: const Icon(Icons.clear),
                    ),
                  ),
                ),
              ),

        
              const SizedBox(
                height: 20,
              ),
          
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: dateCon,
                  decoration: InputDecoration(
                    hintText: 'Date',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5)),
                    suffixIcon: IconButton(
                      onPressed: () {
                        dateCon.clear();
                      },
                      icon: const Icon(Icons.clear),
                    ),
                  ),
                ),
              ),

              const SizedBox(
                height: 15,
              ),

              MaterialButton(
                onPressed: () async {
                  if (id == null) {
                    await _addSched();
                  }
                  if (id != null) {
                    await _updateSched(id);
                  }

                  Navigator.pop(context);
                  startCon.clear();
                  endCon.clear();
                  subjCon.clear();
                  dateCon.clear();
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

  Future<void> _addSched() async {
    await SchedHelper.createSched(
        startCon.text, endCon.text, subjCon.text, dateCon.text);
    _refreshSched();
  }

  Future<void> _updateSched(int id) async {
    await SchedHelper.updateSched(
        id, startCon.text, endCon.text, subjCon.text, dateCon.text);
    _refreshSched();
  }

  void _showDelete(int index) {
    if (index == 0) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Cant Delete!')));
    } else {
      showModalBottomSheet(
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
                            _deleteSched(_sched[index]['id']);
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
          });
    }
  }

  void _deleteSched(int id) async {
    await SchedHelper.deleteSched(id);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
      content: Text('Succesfully deleted Schedule!'),
    ));
    _refreshSched();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Expanded(
            child: ListView.builder(
              shrinkWrap: false,
              itemCount: _sched.length,
              itemBuilder: (context, index) {
                Text start;
                if (index == 0) {
                  start = const Text(
                    'Class Start',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF533C2B)),
                  );
                } else {
                  start = Text(_sched[index]['start'],
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.w400));
                }

                return GestureDetector(
                  onDoubleTap: () => _showForm(_sched[index]['id']),
                  onLongPress: () => _showDelete(index),
                  child: Container(
                    margin: const EdgeInsets.all(1),
                    color: const Color(0xFFF4D7A3),
                    height: 50,
                    child: Center(child: start),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _sched.length,
              itemBuilder: (context, index) {
                Text end;
                if (index == 0) {
                  end = const Text(
                    'Class End',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF533C2B),
                    ),
                  );
                } else {
                  end = Text(_sched[index]['end'],
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.w400));
                }

                return GestureDetector(
                  onDoubleTap: () => _showForm(_sched[index]['id']),
                  onLongPress: () => _showDelete(index),
                  child: Container(
                    margin: const EdgeInsets.all(1),
                    color: const Color(0xFFF4D7A3),
                    height: 50,
                    child: Center(child: end),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _sched.length,
              itemBuilder: (context, index) {
                Text subject;
                if (index == 0) {
                  subject = const Text(
                    'Subject',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF533C2B),
                    ),
                  );
                } else {
                  subject = Text(_sched[index]['subject'],
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w400));
                }

                return GestureDetector(
                  onLongPress: () => _showDelete(index),
                  onDoubleTap: () => _showForm(_sched[index]['id']),
                  child: Container(
                    margin: const EdgeInsets.all(1),
                    color: const Color(0xFFF4D7A3),
                    height: 50,
                    child: Center(child: subject),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _sched.length,
              itemBuilder: (context, index) {
                Text date;
                if (index == 0) {
                  date = const Text(
                    'Date',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF533C2B),
                    ),
                  );
                } else {
                  date = Text(_sched[index]['date'],
                      style: const TextStyle(
                          fontSize: 19, fontWeight: FontWeight.w400));
                }
                return GestureDetector(
                  onLongPress: () => _showDelete(index),
                  onDoubleTap: () => _showForm(_sched[index]['id']),
                  child: Container(
                    margin: const EdgeInsets.all(1),
                    color: const Color(0xFFF4D7A3),
                    height: 50,
                    child: Center(child: date),
                  ),
                );
              },
            ),
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.brown,
          child: const Icon(Icons.add),
          onPressed: () => _showForm(null)),
    );
  }
}
