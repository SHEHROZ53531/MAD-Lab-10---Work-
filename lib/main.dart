import 'package:flutter/material.dart';

void main() => runApp(ToDoApp());

class ToDoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'To-Do Task App',
      home: ToDoHome(),
    );
  }
}

class ToDoHome extends StatefulWidget {
  @override
  State<ToDoHome> createState() => _ToDoHomeState();
}

class _ToDoHomeState extends State<ToDoHome> {
  List<String> tasks = [
    "Complete Flutter project",
    "Revise DSA notes",
    "Call my classmates",
    "Buy groceries",
    "Prepare for viva"
  ];

  final TextEditingController _controller = TextEditingController();

  void addTask() {
    if (_controller.text.isNotEmpty) {
      setState(() => tasks.add(_controller.text));
      _controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // SliverAppBar with title
          SliverAppBar(
            pinned: true,
            expandedHeight: 120,
            flexibleSpace: FlexibleSpaceBar(
              title: Text("To-Do Task Manager"),
              background: Container(color: Colors.blueAccent),
            ),
          ),

          // SliverSafeArea with List of tasks
          SliverSafeArea(
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Stack(
                    children: [
                      TextField(
                        controller: _controller,
                        decoration: InputDecoration(
                          hintText: "Enter new task...",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                      Positioned(
                        right: 4,
                        top: 4,
                        bottom: 4,
                        child: ElevatedButton(
                          onPressed: addTask,
                          child: Text("Add"),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),

                // ListView of tasks with Dismissible
                Container(
                  height: 300,
                  child: ListView.builder(
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      return Dismissible(
                        key: Key(tasks[index]),
                        background: Container(color: Colors.red),
                        onDismissed: (d) {
                          setState(() => tasks.removeAt(index));
                        },
                        child: Card(
                          child: ListTile(
                            leading: Icon(Icons.task_alt, color: Colors.blue),
                            title: Text(tasks[index]),
                            subtitle: Text("Task ${index + 1}"),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("Quick Tasks Grid:",
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),

                // GridView showing short task names
                Container(
                  height: 200,
                  child: GridView.count(
                    crossAxisCount: 2,
                    children: tasks
                        .map(
                          (t) => Card(
                        color: Colors.blue[50],
                        child: Center(
                          child: Text(
                            t,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    )
                        .toList(),
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
